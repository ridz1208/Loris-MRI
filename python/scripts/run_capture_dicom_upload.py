#!/usr/bin/env python3
"""Rehearse raw DICOM ZIP ingestion in an isolated LORIS-MRI fixture."""

import argparse
import gzip
import hashlib
import json
import os
import shutil
import stat
import subprocess
import sys
import tarfile
import tempfile
import zipfile
from collections.abc import Sequence
from pathlib import Path, PurePosixPath
from typing import NoReturn, Protocol

import pydicom
from pydicom.errors import InvalidDicomError
from sqlalchemy import Connection, select, text
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from lib import exitcode
from lib.config_file import DatabaseConfig, SessionCandidateConfig, SessionConfig, load_config
from lib.db.connect import get_database_engine
from lib.db.models.dicom_archive import DbDicomArchive
from lib.db.models.mri_upload import DbMriUpload
from lib.db.queries.config import try_get_config_with_setting_name

DATABASE = 'capture_validator_fixture'
PROFILE = 'isolated.py'
IMPORTER = Path(sys.executable).parent / 'import-dicom-study'
LOADER = Path(__file__).absolute().with_name('run_dicom_archive_loader.py')
DICOM_TAGS = ['StudyInstanceUID', 'PatientName', 'PatientID', 'Modality']


class FixtureConfig(Protocol):
    mysql: DatabaseConfig

    def get_session_config(self, db: Session, patient_id: str) -> SessionConfig | None: ...


class UploadError(Exception):
    def __init__(self, message: str, code: int) -> None:
        super().__init__(message)
        self.code = code


def fail(message: str, code: int = exitcode.INVALID_ARG) -> NoReturn:
    raise UploadError(message, code)


def emit(upload_id: int, stage: str, status: str, **details: str | int) -> None:
    output = sys.stderr if status == 'error' else sys.stdout
    print(json.dumps(dict(upload_id=upload_id, stage=stage, status=status, **details)),
          file=output, flush=True)


def check_fixture(root: Path, source: Path) -> tuple[FixtureConfig, Path]:
    caller = os.getuid()
    for path in (root, root / 'incoming', root / 'logs', root / 'tarchive', root / 'tmp', root / 'configuration'):
        if (path.resolve(strict=True) != path or not path.is_dir()
                or path.stat().st_uid != caller or path.stat().st_mode & 0o077):
            fail('The fixture and its data directories must be private and owned by the caller')
    if source.parent != root / 'incoming' or source.resolve(strict=True) != source:
        fail('Use a regular ZIP file staged directly in the private incoming directory')
    if not source.is_file() or source.suffix.lower() != '.zip':
        fail('The private upload input must be a ZIP file')
    if Path(os.environ.get('LORIS_CONFIG', '/')).resolve() != root / 'configuration':
        fail('LORIS_CONFIG must point to the private fixture configuration')
    db_socket = Path(os.environ.get('MYSQL_UNIX_PORT', '/'))
    if (db_socket.resolve(strict=True) != db_socket or not db_socket.is_socket()
            or db_socket.parent.stat().st_uid != caller or db_socket.parent.stat().st_mode & 0o077):
        fail('An owned private MariaDB socket is required')
    try:
        config: FixtureConfig = load_config(PROFILE)
    except SystemExit as error:
        code = error.code if isinstance(error.code, int) else exitcode.INVALID_ARG
        fail('Could not load the private fixture profile', code)
    mysql: object = getattr(config, 'mysql', None)
    if not isinstance(mysql, DatabaseConfig) or (mysql.host, mysql.database, mysql.username) != (
        'localhost', DATABASE, DATABASE
    ):
        fail('The Python profile must use the private fixture database')
    if not callable(getattr(config, 'get_session_config', None)):
        fail('The fixture profile must provide get_session_config')
    if not IMPORTER.is_file() or not LOADER.is_file():
        fail('Install import-dicom-study in this environment and place this script beside the archive loader')
    return config, db_socket


def extract_zip(source: Path, destination: Path) -> None:
    entries: set[PurePosixPath] = set()
    with zipfile.ZipFile(source) as archive:
        files = archive.infolist()
        if sum(entry.file_size for entry in files) >= shutil.disk_usage(destination).free:
            fail('Insufficient private disk space to unpack the ZIP', exitcode.EXTRACTION_FAILURE)
        for entry in files:
            name = PurePosixPath(entry.filename)
            kind = stat.S_IFMT(entry.external_attr >> 16)
            if (name.is_absolute() or not name.parts or '..' in name.parts or '\\' in entry.filename
                    or kind not in (0, stat.S_IFREG, stat.S_IFDIR) or name in entries):
                fail('ZIP contains an unsafe or duplicate path', exitcode.EXTRACTION_FAILURE)
            entries.add(name)
            target = destination.joinpath(*name.parts)
            if entry.is_dir():
                target.mkdir(parents=True, exist_ok=True)
            else:
                target.parent.mkdir(parents=True, exist_ok=True)
                with archive.open(entry) as file, target.open('xb') as output:
                    shutil.copyfileobj(file, output)


def validate_study(directory: Path, upload: DbMriUpload, config: FixtureConfig, db: Session) -> str:
    setting = try_get_config_with_setting_name(db, 'lookupCenterNameUsing')
    header = setting.value if setting is not None else None
    if header not in ('PatientID', 'PatientName') or not upload.patient_name:
        fail('The upload has no configured DICOM patient identity')
    identities: set[tuple[str, str]] = set()
    found_imaging = False
    for path in directory.rglob('*'):
        if not path.is_file():
            continue
        try:
            dicom = pydicom.dcmread(  # pyright: ignore[reportUnknownMemberType]
                path, stop_before_pixels=True, specific_tags=DICOM_TAGS
            )
        except InvalidDicomError:
            continue
        study_uid = str(dicom.get('StudyInstanceUID', ''))
        if not study_uid:
            continue
        value = str(dicom.get(header, ''))
        if not value.startswith(upload.patient_name):
            fail(f'The {header} read from the DICOM header does not start with '
                 f'^{upload.patient_name} from the mri_upload table', exitcode.INVALID_DICOM)
        identities.add((study_uid, value))
        found_imaging |= dicom.get('Modality') in ('MR', 'PT')
    if len(identities) != 1 or not found_imaging:
        fail('Expected one consistent DICOM study containing MR or PT images', exitcode.INVALID_DICOM)
    study_uid, patient_id = identities.pop()
    session = upload.session
    resolved = config.get_session_config(db, patient_id)
    if (session is None or not isinstance(resolved, SessionCandidateConfig)
            or resolved.create_session is not None
            or (resolved.psc_id, resolved.cand_id, resolved.visit_label) != (
                session.candidate.psc_id, session.cand_id, session.visit_label
            )):
        fail('The DICOM identity did not resolve to the existing upload session',
             exitcode.GET_SESSION_ID_FAILURE)
    return study_uid


def check_registered_archive(archive: DbDicomArchive, root: Path, study_dir: Path, session_id: int) -> None:
    if (archive.source_path != study_dir or archive.session_id != session_id
            or archive.path is None or not archive.series or not archive.files):
        fail('Imported archive, rows or session could not be verified', exitcode.INSERT_FAILURE)
    path = (root / 'tarchive' / archive.path).resolve(strict=True)
    if not path.is_relative_to(root / 'tarchive'):
        fail('The imported archive is outside the verified fixture')
    with path.open('rb') as file:
        outer_md5 = hashlib.file_digest(file, 'md5').hexdigest()
    with tarfile.open(path, 'r:') as outer:
        nested = [entry for entry in outer if entry.isfile() and entry.name.endswith('.tar.gz')]
        if len(nested) != 1:
            fail('Imported archive has no unique DICOM TAR', exitcode.INVALID_TARCHIVE)
        payload = outer.extractfile(nested[0])
        if payload is None:
            fail('The archived DICOM TAR is unreadable', exitcode.INVALID_TARCHIVE)
        with payload, gzip.GzipFile(fileobj=payload) as inner:
            inner_md5 = hashlib.file_digest(inner, 'md5').hexdigest()
    if (outer_md5 != (archive.md5_sum_archive or ' ').split(' ')[0]
            or inner_md5 != (archive.md5_sum_dicom_only or ' ').split(' ')[0]):
        fail('Imported archive checksums did not verify', exitcode.INVALID_TARCHIVE)


def run_child(command: Sequence[str | Path], log_path: Path) -> None:
    with log_path.open('xb') as log:
        result = subprocess.run(command, stdout=log, stderr=subprocess.STDOUT, check=False)
    if result.returncode:
        code = result.returncode if result.returncode > 0 else 128 - result.returncode
        fail(f'{Path(command[0]).name} exited {result.returncode}. Original output is in {log_path}', code)


def require_lock(connection: Connection, name: str) -> None:
    acquired = connection.execute(text('SELECT GET_LOCK(:name, 0)'), {'name': name}).scalar_one()
    if acquired != 1:
        fail('An ingestion process already holds the requested lock', exitcode.UPDATE_FAILURE)


def ingest(db: Session, locks: Connection, config: FixtureConfig, root: Path, upload_id: int, source: Path) -> int:
    stage = 'check_upload'
    claimed = False
    eligible = False
    try:
        upload = db.get(DbMriUpload, upload_id)
        if upload is None or upload.upload_path != source or upload.is_phantom:
            fail('Expected a matching existing non-phantom upload and its bound ZIP path')
        if upload.inserting or upload.insertion_complete or upload.dicom_archive_id is not None:
            fail('The upload is active, complete, or already has an archive. Inspect it before retrying.')
        eligible = True
        session_id = upload.session_id
        if not session_id:
            fail('The upload needs a known existing session', exitcode.GET_SESSION_ID_FAILURE)
        for setting, expected in (('dataDirBasepath', root), ('tarchiveLibraryDir', root / 'tarchive')):
            entry = try_get_config_with_setting_name(db, setting)
            if entry is None or entry.value is None or Path(entry.value).resolve(strict=True) != expected:
                fail(f'{setting} does not match the private fixture')

        logs = Path(tempfile.mkdtemp(prefix=f'raw-{upload_id}.', dir=root / 'logs'))
        study = Path(tempfile.mkdtemp(prefix='raw.', dir=root / 'tmp')) / f'upload-{upload_id}'
        study.mkdir()
        stage = 'extract_zip'
        extract_zip(source, study)
        emit(upload_id, stage, 'ok')
        stage = 'validate_dicom_identity'
        study_uid = validate_study(study, upload, config, db)
        emit(upload_id, stage, 'ok')

        stage = 'import_archive'
        require_lock(locks, 'capture-study-' + hashlib.sha256(study_uid.encode()).hexdigest()[:40])
        archive_query = select(DbDicomArchive).where(DbDicomArchive.study_uid == study_uid)
        if db.scalars(archive_query).first() is not None:
            fail('A catalog archive already exists for this study. Inspect it before retrying.')
        upload.inserting = True
        upload.is_candidate_info_validated = True
        db.commit()
        claimed = True
        run_child([IMPORTER, '-p', PROFILE, '-s', study, '--insert', '--session'],
                  logs / 'archive-import.log')
        archive = db.scalars(archive_query).one_or_none()
        if archive is None:
            fail('Archive importer did not register a catalog row', exitcode.INSERT_FAILURE)
        check_registered_archive(archive, root, study, session_id)
        archive_id = archive.id
        upload.dicom_archive_id = archive_id
        db.commit()
        emit(upload_id, stage, 'ok', archive_id=archive_id, log_dir=logs.name)

        stage = 'load_archive'
        run_child([sys.executable, LOADER, '-p', PROFILE, '-u', str(upload_id), '-v'],
                  logs / 'archive-loader.log')
        db.refresh(upload)
        native = db.execute(text(
            "SELECT COUNT(*) FROM files WHERE TarchiveSource=:id AND OutputType='native' AND FileType='nii'"
        ), {'id': archive_id}).scalar_one()
        if not (native and upload.is_dicom_archive_validated and upload.insertion_complete
                and not upload.inserting and native == upload.number_of_minc_inserted
                and upload.number_of_minc_created is not None and native <= upload.number_of_minc_created):
            fail('Archive loader exited without verified native registrations and completion',
                 exitcode.PROGRAM_EXECUTION_FAILURE)
        emit(upload_id, stage, 'ok', archive_id=archive_id, inserted=native,
             created=upload.number_of_minc_created)
        return 0
    except (UploadError, OSError, ValueError, SQLAlchemyError, tarfile.TarError, zipfile.BadZipFile) as error:
        try:
            db.rollback()
            if claimed or (eligible and stage == 'validate_dicom_identity'):
                upload = db.get(DbMriUpload, upload_id)
                if upload is not None:
                    upload.inserting = False
                    if not claimed:
                        upload.is_candidate_info_validated = False
                    db.commit()
        except SQLAlchemyError:
            emit(upload_id, stage, 'error', message='Could not clear the private upload state')
        code = error.code if isinstance(error, UploadError) else exitcode.PROGRAM_EXECUTION_FAILURE
        emit(upload_id, stage, 'error', exit_code=code, message=str(error))
        return code


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--fixture-root', type=Path, required=True)
    parser.add_argument('--upload-id', type=int, required=True)
    parser.add_argument('--zip', type=Path, required=True)
    args = parser.parse_args()
    os.umask(0o077)
    root = Path(args.fixture_root).absolute()
    source = Path(args.zip).absolute()
    upload_id = int(args.upload_id)
    try:
        config, db_socket = check_fixture(root, source)
        engine = get_database_engine(config.mysql)
        with engine.connect() as locks:
            identity = locks.execute(text('SELECT DATABASE(), @@socket, @@skip_networking')).one()
            if tuple(identity) != (DATABASE, str(db_socket), 1):
                fail('The database connection is not the expected socket-only fixture')
            require_lock(locks, f'capture-upload-{upload_id}')
            try:
                with Session(engine) as db:
                    return ingest(db, locks, config, root, upload_id, source)
            finally:
                locks.execute(text('SELECT RELEASE_ALL_LOCKS()'))
    except (UploadError, OSError, SQLAlchemyError) as error:
        code = error.code if isinstance(error, UploadError) else exitcode.PROGRAM_EXECUTION_FAILURE
        emit(upload_id, 'fixture_guard', 'error', exit_code=code, message=str(error))
        return code


if __name__ == '__main__':
    raise SystemExit(main())
