# C-BIG integration database

<!-- C-BIG override: document the deployment schema and synthetic fixtures used by this fork's CI. -->

`schema.sql` contains the 291 base-table definitions from the default database
`cbigr_test` on `cbigr-test.bic`, captured on 2026-12-16 (MariaDB 10.6.19).
It includes no deployed records, views, triggers, routines, grants, or database
selection statements. Changing table-level `AUTO_INCREMENT` counters are removed.

`seed.sql` contains selected synthetic rows from `raisinbread/RB_files/` in
`aces/Loris` commit `d596106c2b7fbdd7e5a0b6529b0940d90b20c65b`.
No records were exported from C-BIG. Each table's inserts
have a comment explaining their purpose. The seed supplies:

- Five subjects and their tested visits: MTL001/V2 (DICOM conversion), ROM168/V2
  (DICOM import), ROM184/V3 (NIfTI insertion), OTT203/V3 (archive validation), and
  DCC090/V2 (MRI BIDS import).
- Their projects, sites, cohorts, and referenced parent rows; Pumpernickel/Fresh
  supports creating the EEG BIDS subject OTT166 during the test.
- Configuration read or updated by the installers and import tests, seven MRI
  protocols and their targeting groups, and parameter types referenced by the
  shared imaging fixtures. Imports create additional parameter types as needed.
- The five HED tags used by `Face13/events.json`, their ancestor nodes, and their
  schema definition.
- File types `nii`, `txt`, `ctf`, `edf`, `tsv`, and `json`, and lookup values used by
  Face13 and ds000246: fourteen channel types, `good` status, `raw` output,
  EEG/MEG modalities, and the coordinate/electrode definitions used by these files.

Unrelated subjects, visits, configuration, permissions, modules, HED tags,
and existing electrophysiological acquisitions are omitted. The imaging records in
`test/RB_SQL/` are loaded afterward, followed by `install/install_database.sql` to
set container paths. `RB_zz_meg_ctf.sql` creates the Brainstorm subject and visit.

The seeds omit upstream-only configuration, project, and candidate columns.
Session references translate upstream candidate IDs to external `CandID` values;
scan types use C-BIG's `ID` / `Scan_type` columns. These adaptations are committed
SQL, not transformations performed during CI.

When adding tests, add only the synthetic rows their inputs, lookup queries, and
foreign-key dependencies require. Retain source IDs where the shared imaging
fixtures reference them. Do not copy complete Raisinbread tables as a shortcut;
explain each new group of rows and run the complete integration suite.

Run `./test/run_integration_tests.sh` as usual. No LORIS core ref or SSH access is
needed during CI. Test data download, image caching, and pytest use the shared
integration harness.

## Refreshing the schema

Export only base tables from the configured application database using SSH and
the host's default MySQL credentials. With the installed MySQL 8 dump client, use
`mysqldump --no-data --skip-triggers --skip-lock-tables --no-tablespaces
--column-statistics=0 --skip-comments cbigr_test TABLE...`, listing base tables
from `information_schema.TABLES` where `TABLE_SCHEMA = DATABASE()` and
`TABLE_TYPE = 'BASE TABLE'`. Do not use `--databases`, which adds database names.
Remove table-level ` AUTO_INCREMENT=N` options, preserve column `AUTO_INCREMENT`
attributes, and update the provenance comment. Review the result for data and
deployment-specific identifiers before committing it.

Keep the snapshot faithful to deployment. Adapt synthetic inserts to schema
changes and rerun integration tests; do not change the snapshot to hide an ORM
or application incompatibility.

The ORM mappings and schema-check integration test are unchanged. That test is
expected to fail and report the known deployment differences: fourteen zero
defaults, the candidate primary-key flags, and nullable channel types. Its failure
is retained in pytest and CI results; it is neither skipped nor marked as an
expected failure.
