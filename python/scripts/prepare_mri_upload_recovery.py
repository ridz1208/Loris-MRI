#!/usr/bin/env python
"""Verify a registered DICOM archive and optionally stage a verified recovery copy."""

import argparse
import json
import os
import re
import shutil
import sys
from dataclasses import dataclass
from pathlib import Path
from tempfile import TemporaryDirectory

from loris_utils.crypto import compute_file_md5_hash


class RecoveryError(Exception):
    """An expected preparation failure with a code safe to include in logs."""


@dataclass(frozen=True)
class RecoverySource:
    archive_id: int
    archive_dir: Path
    archive_path: Path
    catalog_md5: str | None
    data_dir: Path
    incoming_dir: Path | None


def lookup_source(profile: str, upload_id: int) -> RecoverySource:
    """Read the upload and its associated archive using a read-only database transaction."""
    from sqlalchemy import text
    from sqlalchemy.exc import SQLAlchemyError
    from sqlalchemy.orm import Session

    from lib.config_file import DatabaseConfig, load_config
    from lib.db.connect import get_database_engine
    from lib.db.queries.config import try_get_config_with_setting_name
    from lib.db.queries.mri_upload import try_get_mri_upload_with_id

    config = load_config(profile)
    mysql = getattr(config, 'mysql', None)
    if not isinstance(mysql, DatabaseConfig):
        raise RecoveryError('invalid_database_profile')

    engine = get_database_engine(mysql)
    try:
        with Session(engine, autoflush=False) as db:
            db.execute(text('START TRANSACTION READ ONLY'))
            upload = try_get_mri_upload_with_id(db, upload_id)
            if upload is None:
                raise RecoveryError('upload_not_found')
            if upload.inserting:
                raise RecoveryError('upload_inserting')

            archive = upload.dicom_archive
            if archive is None:
                raise RecoveryError('archive_not_linked')
            if len(archive.mri_uploads) != 1:
                raise RecoveryError('archive_shared_by_uploads')
            if archive.pending_transfer:
                raise RecoveryError('archive_pending_transfer')
            if upload.session_id is not None and archive.session_id is not None:
                if upload.session_id != archive.session_id:
                    raise RecoveryError('archive_session_mismatch')
            if archive.path is None:
                raise RecoveryError('archive_location_missing')

            archive_dir = try_get_config_with_setting_name(db, 'tarchiveLibraryDir')
            data_dir = try_get_config_with_setting_name(db, 'dataDirBasepath')
            incoming_dir = try_get_config_with_setting_name(db, 'MRIUploadIncomingPath')
            if archive_dir is None or not archive_dir.value or data_dir is None or not data_dir.value:
                raise RecoveryError('storage_config_missing')

            return RecoverySource(
                archive_id=archive.id,
                archive_dir=Path(archive_dir.value),
                archive_path=archive.path,
                catalog_md5=archive.md5_sum_archive,
                data_dir=Path(data_dir.value),
                incoming_dir=Path(incoming_dir.value) if incoming_dir and incoming_dir.value else None,
            )
    except SQLAlchemyError as error:
        raise RecoveryError('archive_lookup_failed') from error
    finally:
        engine.dispose()


def verify_archive(source: RecoverySource) -> tuple[Path, str]:
    tokens = (source.catalog_md5 or '').split()
    if not tokens or not re.fullmatch(r'[0-9a-fA-F]{32}', tokens[0]):
        raise RecoveryError('catalog_checksum_missing')
    expected_md5 = tokens[0].lower()

    archive_dir = source.archive_dir.resolve()
    archive = (archive_dir / source.archive_path).resolve(strict=True)
    if not archive.is_relative_to(archive_dir):
        raise RecoveryError('archive_outside_storage')
    if not archive.is_file():
        raise RecoveryError('archive_not_regular_file')
    if compute_file_md5_hash(archive) != expected_md5:
        raise RecoveryError('archive_checksum_mismatch')
    return archive, expected_md5


def stage_backup(source: RecoverySource, archive: Path, expected_md5: str, backup_dir: Path, upload_id: int) -> Path:
    backup_dir = backup_dir.resolve(strict=True)
    storage_dirs = (source.archive_dir, source.data_dir, source.incoming_dir)
    if any(path is not None and backup_dir.is_relative_to(path.resolve()) for path in storage_dirs):
        raise RecoveryError('backup_dir_inside_storage')

    destination_info = backup_dir.stat()
    if not backup_dir.is_dir() or destination_info.st_uid != os.geteuid() or destination_info.st_mode & 0o077:
        raise RecoveryError('backup_dir_not_private')

    backup = backup_dir / f'archive-{source.archive_id}-upload-{upload_id}.tar'
    if os.path.lexists(backup):
        raise RecoveryError('backup_already_exists')

    # Publish the checked file in a single operation that cannot overwrite another backup.
    with TemporaryDirectory(prefix='.mri-recovery-', dir=backup_dir) as temporary:
        staged = Path(temporary) / 'archive.tar'
        with archive.open('rb') as input_file, staged.open('xb') as output_file:
            staged.chmod(0o600)
            shutil.copyfileobj(input_file, output_file)
            output_file.flush()
            os.fsync(output_file.fileno())

        if compute_file_md5_hash(staged) != expected_md5:
            raise RecoveryError('backup_checksum_mismatch')
        try:
            os.link(staged, backup)
        except FileExistsError as error:
            raise RecoveryError('backup_already_exists') from error
    return backup


def log_event(upload_id: int, stage: str, status: str, **details: str | int) -> None:
    stream = sys.stderr if status == 'error' else sys.stdout
    print(json.dumps(dict(upload_id=upload_id, stage=stage, status=status, **details)), file=stream, flush=True)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile', required=True, help='Database profile from LORIS_CONFIG/.loris_mri')
    parser.add_argument('--upload-id', required=True, type=int, help='ID of the registered MRI upload')
    parser.add_argument('--backup-dir', type=Path, help='Existing private directory outside LORIS data storage')
    args = parser.parse_args()
    if args.upload_id <= 0:
        parser.error('--upload-id must be positive')

    stage = 'lookup'
    try:
        source = lookup_source(args.profile, args.upload_id)
        log_event(args.upload_id, stage, 'ok', archive_id=source.archive_id)

        stage = 'verify_archive'
        archive, checksum = verify_archive(source)
        log_event(args.upload_id, stage, 'ok')

        if args.backup_dir is not None:
            stage = 'backup'
            backup = stage_backup(source, archive, checksum, args.backup_dir, args.upload_id)
            log_event(args.upload_id, stage, 'ok', file=backup.name)
    except RecoveryError as error:
        log_event(args.upload_id, stage, 'error', code=str(error))
        return 1
    except FileNotFoundError:
        log_event(args.upload_id, stage, 'error', code='path_missing')
        return 1
    except (OSError, RuntimeError):
        log_event(args.upload_id, stage, 'error', code='operation_failed')
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
