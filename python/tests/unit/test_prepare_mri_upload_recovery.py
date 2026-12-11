import unittest
from dataclasses import replace
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from loris_utils.crypto import compute_file_md5_hash

from scripts.prepare_mri_upload_recovery import RecoveryError, RecoverySource, stage_backup, verify_archive


class TestPrepareMriUploadRecovery(unittest.TestCase):
    def setUp(self) -> None:
        temporary = TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name).resolve()
        self.archive_dir = self.root / 'data' / 'tarchive'
        self.archive_dir.mkdir(parents=True)
        self.archive = self.archive_dir / 'test.tar'
        self.archive.write_bytes(b'example archive bytes')
        self.backup_dir = self.root / 'backups'
        self.backup_dir.mkdir(mode=0o700)
        self.checksum = compute_file_md5_hash(self.archive)
        self.source = RecoverySource(
            archive_id=20,
            archive_dir=self.archive_dir,
            archive_path=Path(self.archive.name),
            catalog_md5=f'{self.checksum.upper()}   test.tar',
            data_dir=self.archive_dir.parent,
            incoming_dir=self.root / 'incoming',
        )

    def test_verify_checks_catalog_checksum_and_path(self) -> None:
        self.assertEqual(verify_archive(self.source), (self.archive, self.checksum))
        self.assertEqual(verify_archive(replace(self.source, archive_path=self.archive)), (self.archive, self.checksum))
        self.archive.write_bytes(b'corrupt')
        with self.assertRaisesRegex(RecoveryError, 'archive_checksum_mismatch'):
            verify_archive(self.source)
        with self.assertRaisesRegex(RecoveryError, 'catalog_checksum_missing'):
            verify_archive(replace(self.source, catalog_md5=''))

    def test_verify_rejects_symlink_outside_archive_storage(self) -> None:
        outside = self.root / 'outside.tar'
        self.archive.rename(outside)
        self.archive.symlink_to(outside)
        with self.assertRaisesRegex(RecoveryError, 'archive_outside_storage'):
            verify_archive(self.source)

    def test_stage_backup_is_private_and_refuses_overwrite(self) -> None:
        backup = stage_backup(self.source, self.archive, self.checksum, self.backup_dir, upload_id=10)
        self.assertEqual(backup.name, 'archive-20-upload-10.tar')
        self.assertEqual(backup.stat().st_mode & 0o777, 0o600)
        self.assertEqual(backup.read_bytes(), self.archive.read_bytes())
        with self.assertRaisesRegex(RecoveryError, 'backup_already_exists'):
            stage_backup(self.source, self.archive, self.checksum, self.backup_dir, upload_id=10)
        self.assertEqual(list(self.backup_dir.iterdir()), [backup])

    def test_stage_backup_does_not_publish_bad_copy(self) -> None:
        self.archive.write_bytes(b'changed after verification')
        with self.assertRaisesRegex(RecoveryError, 'backup_checksum_mismatch'):
            stage_backup(self.source, self.archive, self.checksum, self.backup_dir, upload_id=10)
        self.assertEqual(list(self.backup_dir.iterdir()), [])

    def test_stage_backup_cleans_up_if_another_process_creates_the_target(self) -> None:
        backup = self.backup_dir / 'archive-20-upload-10.tar'

        def publish_competing_backup(_staged: Path, _destination: Path) -> None:
            backup.write_bytes(b'other backup')
            raise FileExistsError

        with patch('scripts.prepare_mri_upload_recovery.os.link', side_effect=publish_competing_backup):
            with self.assertRaisesRegex(RecoveryError, 'backup_already_exists'):
                stage_backup(self.source, self.archive, self.checksum, self.backup_dir, upload_id=10)
        self.assertEqual(backup.read_bytes(), b'other backup')
        self.assertEqual(list(self.backup_dir.iterdir()), [backup])

    def test_stage_backup_rejects_live_storage_and_public_directory(self) -> None:
        incoming = self.root / 'incoming'
        incoming.mkdir(mode=0o700)
        for destination in (self.archive_dir, self.archive_dir.parent, incoming):
            with self.assertRaisesRegex(RecoveryError, 'backup_dir_inside_storage'):
                stage_backup(self.source, self.archive, self.checksum, destination, upload_id=10)
        self.backup_dir.chmod(0o755)
        with self.assertRaisesRegex(RecoveryError, 'backup_dir_not_private'):
            stage_backup(self.source, self.archive, self.checksum, self.backup_dir, upload_id=10)
