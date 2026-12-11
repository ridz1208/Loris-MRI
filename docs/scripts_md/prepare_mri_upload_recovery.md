# Prepare an MRI upload for recovery

Run this command in the LORIS-MRI Python environment before retrying a registered upload. Use the database profile for the site you intend to check.

```bash
python python/scripts/prepare_mri_upload_recovery.py \
  --profile database_config.py \
  --upload-id 123
```

The command reads the upload and its linked archive, checks the archive path against the configured storage directory, and compares the full archive checksum with the catalog value. It reports a separate JSON event for each stage. A failed check returns a nonzero exit status. Events include the upload ID and a short error code without DICOM headers or source paths.

To keep a recovery copy, supply an existing directory owned by your account with mode `0700`, outside the LORIS data, archive, and incoming directories.

```bash
python python/scripts/prepare_mri_upload_recovery.py \
  --profile database_config.py \
  --upload-id 123 \
  --backup-dir /path/to/private/recovery
```

The command checks the copied file before publishing it as `archive-<archive-id>-upload-<upload-id>.tar`. It refuses to overwrite a previous backup. Keep this copy aside and use a separate working copy for re-ingestion.

A successful run verifies the catalog checksum and, with `--backup-dir`, preserves the source archive. Full recovery also requires a backup of the registered database rows and derived files, including JSON sidecars and thumbnails. Deletion, rollback, reinsertion, and post-replay checks are outside this command.
