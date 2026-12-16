# C-BIG MEG port notes

`cbig-meg` retains the C-BIG adaptation of upstream `3f95717` and the
previously replayed stack through `96aa6587`. It now replays
`96aa6587..979e4a4d` in upstream order. This replaces the old importer,
permission and server commits (`dee738f9`, `f8e15197`, `95c15e4f`) with
`5bc8ebf1`, `65ad4542`, `979e4a4d`. The final `sync models with cbig`
commit retains the C-BIG model adjustments.

## C-BIG compatibility

Existing C-BIG mappings remain, including `files.AcquisitionProtocolID`,
`session.CandID`, candidate GUID, project fields, MRI scan-type handling,
and event/HED mappings. Task events retain the previous MEG port's integer
EventSample and decimal ResponseTime mappings; fractional response times are
passed through without truncation.

The final commit excludes `candidate.DoD_precision`, `ConfigCategories`,
`ConfigSettings.CategoryID` and its relationship, and
`ConfigSettings.Multilingual`, and `candidate.RegistrationCohortID`
(including its relationship). Restore these mappings when C-BIG upgrades
to LORIS 30. C-BIG does not map `users.TOTPSecret`.

The replay includes the upstream head-shape models required by the BIDS
file-information commit, which were absent from the older C-BIG baseline.

## Database contracts to check before integration

The full upstream tarchive cleanup is accepted: use `StudyInstanceUID` and
nullable `InstitutionName`, and stop maintaining the legacy summary/tar
versions, acquisition metadata, transfer fields, and symbolic center name.
Review the archive model's nullability and defaults against the database.

The existing MEG/BIDS contracts remain: `bids_dataset`, `bids_file`, BIDS
links on imaging/physiological/event/head-shape files, MEG head-shape tables,
`meegqc_file` and `meegqc_file_acquisition`, and the server's permission,
module and login-history contracts. Coordinate systems additionally require
nullable `BidsFileID` referencing `bids_file.ID` with `ON DELETE SET NULL`.
Review the coordinate-system electrode/point foreign keys and deletion rules.

Server configuration still requires `JWTKey`, visualization settings, and
module/permission installation data. This replay does not migrate a database.

## Validation boundary

Unit tests use in-memory SQLite. Live import/server integration requires a
migrated C-BIG database and runtime. The incoming Raisinbread fixtures target
the upstream schema, including `session.CandidateID`; they need C-BIG-specific
data before running against the C-BIG schema.

## December 2026 schema review

Read-only metadata inspection used the default MySQL database `cbigr_test`
on `cbigr-test.bic`. All tables newly mapped by `61c916a7` exist there.
The final sync commit maps new MRI/BIDS models to C-BIG scan-type columns
and foreign keys. Replacement error models retain `CandID`; new error
registration functions write `candidate.cand_id` or `session.cand_id`,
rather than the upstream internal candidate identifier.

The `b2c3776a` BIDS changes are retained without adaptation. Before full
integration, apply the corresponding database migration for
`bids_file.Suffix`, `bids_file.Extension`, and `bids_file_entity`, including
the cascading `FileID` foreign key. They were absent during inspection.
No database migration is performed by this branch replay.

The existing tarchive/schema mismatch was reviewed and explicitly deferred;
this update does not add legacy archive support or migrate those tables.
Full C-BIG integration testing is a separate step.
