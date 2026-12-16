-- C-BIG override: minimal synthetic fixtures for the C-BIG integration schema.
-- Source: aces/Loris d596106c2b7fbdd7e5a0b6529b0940d90b20c65b, raisinbread/RB_files.
-- Only public synthetic data is included; the schema snapshot contains no deployed records.
-- Parent rows referenced by test/RB_SQL and importer lookup values are retained.
SET FOREIGN_KEY_CHECKS=0;

-- C-BIG override: Importer and installer settings only.
-- Config (15 rows)
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (23,27,'/data-raisinbread/');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (31,35,'/data/demo/bin/mri/');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (40,51,'[a-zA-Z]{3}[0-9]{4}_[0-9]{6}_[vV][0-9]+');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (53,71,'demo');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (54,72,'yourname@example.com');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (55,73,'/data/demo/bin/mri/dicom-archive/get_dicom_info.pl');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (58,76,'dcm2mnc');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (59,77,'/data-raisinbread/tarchive/');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (60,78,'PatientName');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (76,88,'localizer');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (77,88,'scout');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (97,70,'/data-raisinbread/');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (98,93,'V1');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (121,125,'false');
INSERT INTO `Config` (`ID`, `ConfigID`, `Value`) VALUES (136,142,'/data-raisinbread/');

-- C-BIG override: Definitions for the settings below; C-BIG omits CategoryID/Multilingual.
-- ConfigSettings (15 rows)
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (27,'imagePath','Path to images for display in Imaging Browser (e.g. /data/$project/data/) ',1,0,'web_path','Images',9);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (35,'MRICodePath','Path to directory where Loris-MRI (git) code is installed',1,0,'path','LORIS-MRI code',6);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (51,'patientIDRegex','Regex for masking the Patient ID header field',1,0,'text','Patient ID regex',1);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (70,'dataDirBasepath','Base Path to the data directory of Loris-MRI',1,0,'web_path','Loris-MRI Data Directory',1);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (71,'prefix','Study prefix or study name',1,0,'text','Study Name',2);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (72,'mail_user','User to be notified during imaging pipeline execution',1,0,'text','User to notify when executing the pipeline',3);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (73,'get_dicom_info','Full path to get_dicom_info.pl',1,0,'path','Full path to get_dicom_info.pl script',4);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (76,'converter','If converter is set to dcm2mnc, the c-version of dcm2mnc will be used. If however you want to use any of the various versions of the converter, you will have to specify what it is called and the uploader will try to invoke it',1,0,'text','DICOM converter tool to use (dcm2mnc or dcm2niix)',7);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (77,'tarchiveLibraryDir','Location of storing the library of used tarchives. If this is not set, they will not be moved',1,0,'path','Path to Tarchives',8);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (78,'lookupCenterNameUsing','DICOM field (either PatientName or PatientID) to use to get the patient identifiers and the center name of the DICOM study',1,0,'lookup_center','Patient identifiers and center name lookup variable',9);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (88,'excluded_series_description','Series description to be excluded from insertion into the database (typically localizers and scouts)',1,1,'text','Series description to exclude from imaging insertion',21);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (93,'default_bids_vl','Default visit label to use when no visit label set in the BIDS dataset',1,0,'text','Default visit label for BIDS dataset',14);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (101,'MINCToolsPath','Path to the MINC tools',1,0,'web_path','Path to the MINC tools',12);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (125,'useEEGBrowserVisualizationComponents','Whether to enable the visualization components on the EEG Browser module',1,0,'boolean','Enable the EEG Browser components',4);
INSERT INTO `ConfigSettings` (`ID`, `Name`, `Description`, `Visible`, `AllowMultiple`, `DataType`, `Label`, `OrderNumber`) VALUES (142,'EEGChunksPath','Path to store the EEG chunks for Visualization',1,0,'text','EEG chunks path',16);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- ImagingFileTypes (6 rows)
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('ctf','CTF data format (MEG)');
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('edf','European data format (EEG)');
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('json','JSON file');
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('nii','NIfTI file');
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('tsv','Tab separated values (TSV) file');
INSERT INTO `ImagingFileTypes` (`type`, `description`) VALUES ('txt','text file');

-- C-BIG override: Projects referenced by fixture subjects and dataset metadata.
-- Project (2 rows)
INSERT INTO `Project` (`ProjectID`, `Name`, `Alias`, `recruitmentTarget`) VALUES (1,'Pumpernickel','PUMP',200);
INSERT INTO `Project` (`ProjectID`, `Name`, `Alias`, `recruitmentTarget`) VALUES (3,'Challah','CHA',250);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- Visit_Windows (3 rows)
INSERT INTO `Visit_Windows` (`ID`, `Visit_label`, `WindowMinDays`, `WindowMaxDays`, `OptimumMinDays`, `OptimumMaxDays`, `WindowMidpointDays`) VALUES (1,'V1',NULL,NULL,NULL,NULL,NULL);
INSERT INTO `Visit_Windows` (`ID`, `Visit_label`, `WindowMinDays`, `WindowMaxDays`, `OptimumMinDays`, `OptimumMaxDays`, `WindowMidpointDays`) VALUES (2,'V2',NULL,NULL,NULL,NULL,NULL);
INSERT INTO `Visit_Windows` (`ID`, `Visit_label`, `WindowMinDays`, `WindowMaxDays`, `OptimumMinDays`, `OptimumMaxDays`, `WindowMidpointDays`) VALUES (3,'V3',NULL,NULL,NULL,NULL,NULL);

-- C-BIG override: Synthetic subjects referenced by imaging fixtures and import tests; no deployed records.
-- candidate (5 rows)
INSERT INTO `candidate` (`ID`, `CandID`, `PSCID`, `ExternalID`, `DoB`, `DoD`, `EDC`, `Sex`, `RegistrationCenterID`, `RegistrationProjectID`, `Ethnicity`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `flagged_caveatemptor`, `flagged_reason`, `flagged_other`, `flagged_other_status`, `Testdate`, `Entity_type`, `ProbandSex`, `ProbandDoB`) VALUES (162,300001,'MTL001',NULL,'2003-10-31',NULL,'2003-11-30','Male',2,1,'White','Y','2016-01-23',NULL,'admin','2016-01-23','false',NULL,NULL,NULL,'2019-06-20 12:10:04','Human',NULL,NULL);
INSERT INTO `candidate` (`ID`, `CandID`, `PSCID`, `ExternalID`, `DoB`, `DoD`, `EDC`, `Sex`, `RegistrationCenterID`, `RegistrationProjectID`, `Ethnicity`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `flagged_caveatemptor`, `flagged_reason`, `flagged_other`, `flagged_other_status`, `Testdate`, `Entity_type`, `ProbandSex`, `ProbandDoB`) VALUES (364,300203,'OTT203',NULL,'2003-01-19',NULL,'2003-02-19','Male',3,1,'Indigenous','Y','2016-04-09',NULL,'admin','2016-04-09','false',NULL,NULL,NULL,'2019-06-20 12:10:04','Human',NULL,NULL);
INSERT INTO `candidate` (`ID`, `CandID`, `PSCID`, `ExternalID`, `DoB`, `DoD`, `EDC`, `Sex`, `RegistrationCenterID`, `RegistrationProjectID`, `Ethnicity`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `flagged_caveatemptor`, `flagged_reason`, `flagged_other`, `flagged_other_status`, `Testdate`, `Entity_type`, `ProbandSex`, `ProbandDoB`) VALUES (499,400168,'ROM168',NULL,'2006-04-11',NULL,'2016-07-11','Female',4,3,NULL,'Y','2016-05-10',NULL,'admin','2016-05-10','false',NULL,NULL,NULL,'2019-06-20 12:10:04','Human',NULL,NULL);
INSERT INTO `candidate` (`ID`, `CandID`, `PSCID`, `ExternalID`, `DoB`, `DoD`, `EDC`, `Sex`, `RegistrationCenterID`, `RegistrationProjectID`, `Ethnicity`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `flagged_caveatemptor`, `flagged_reason`, `flagged_other`, `flagged_other_status`, `Testdate`, `Entity_type`, `ProbandSex`, `ProbandDoB`) VALUES (515,400184,'ROM184',NULL,'2005-11-25',NULL,'2016-02-25','Male',4,3,NULL,'Y','2016-05-12',NULL,'admin','2016-05-12','false',NULL,NULL,NULL,'2019-06-20 12:10:04','Human',NULL,NULL);
INSERT INTO `candidate` (`ID`, `CandID`, `PSCID`, `ExternalID`, `DoB`, `DoD`, `EDC`, `Sex`, `RegistrationCenterID`, `RegistrationProjectID`, `Ethnicity`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `flagged_caveatemptor`, `flagged_reason`, `flagged_other`, `flagged_other_status`, `Testdate`, `Entity_type`, `ProbandSex`, `ProbandDoB`) VALUES (1004,587630,'DCC090','677','2006-05-01',NULL,'2016-06-21','Male',1,1,NULL,'Y','2016-03-04','admin','admin','2016-03-04','true',1,NULL,NULL,'2019-06-20 12:10:04','Human','Female','2016-03-31');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- caveat_options (1 rows)
INSERT INTO `caveat_options` (`ID`, `Description`) VALUES (1,'Met exclusionary criteria after enrollment in study');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- cohort (3 rows)
INSERT INTO `cohort` (`CohortID`, `title`, `useEDC`, `WindowDifference`, `RecruitmentTarget`) VALUES (1,'Stale',0,'optimal',100);
INSERT INTO `cohort` (`CohortID`, `title`, `useEDC`, `WindowDifference`, `RecruitmentTarget`) VALUES (2,'Fresh',0,'optimal',100);
INSERT INTO `cohort` (`CohortID`, `title`, `useEDC`, `WindowDifference`, `RecruitmentTarget`) VALUES (3,'Low Yeast',1,'battery',100);

-- C-BIG override: Schema definition referenced by the retained HED nodes.
-- hed_schema (1 rows)
INSERT INTO `hed_schema` (`ID`, `Name`, `Version`, `Description`, `URL`) VALUES (1,'HED8.1.0','8.1.0','This schema includes an xsd and requires unit class, unit modifier, value class, schema attribute and property sections.\n\n','https://raw.githubusercontent.com/hed-standard/hed-schemas/main/standard_schema/hedxml/HED8.1.0.xml');

-- C-BIG override: Five HED tags used by Face13/events.json and their ancestor nodes only.
-- hed_schema_nodes (17 rows)
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (1,NULL,1,'Event','Event','Something that happens at a given time and (typically) place. Elements of this tag subtree designate the general category in which an event falls.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (2,1,1,'Sensory-event','Event/Sensory-event','Something perceivable by the participant. An event meant to be an experimental stimulus should include the tag Task-property/Task-event-role/Experimental-stimulus.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (170,NULL,1,'Item','Item','An independently existing thing (living or nonliving).');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (171,170,1,'Biological-item','Item/Biological-item','An entity that is biological, that is related to living organisms.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (172,171,1,'Anatomical-item','Item/Biological-item/Anatomical-item','A biological structure, system, fluid or other substance excluding single molecular entities.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (174,172,1,'Body-part','Item/Biological-item/Anatomical-item/Body-part','Any part of an organism.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (175,174,1,'Head','Item/Biological-item/Anatomical-item/Body-part/Head','The upper part of the human body, or the front or upper part of the body of an animal, typically separated from the rest of the body by a neck, and containing the brain, mouth, and sense organs.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (178,175,1,'Face','Item/Biological-item/Anatomical-item/Body-part/Head/Face','The anterior portion of the head extending from the forehead to the chin and ear to ear. The facial structures contain the eyes, nose and mouth, cheeks and jaws.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (401,NULL,1,'Property','Property','Something that pertains to a thing. A characteristic of some entity. A quality or feature regarded as a characteristic or inherent part of someone or something. HED attributes are adjectives or adverbs.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (402,401,1,'Agent-property','Property/Agent-property','Something that pertains to an agent.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (403,402,1,'Agent-state','Property/Agent-property/Agent-state','The state of the agent.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (419,403,1,'Agent-emotional-state','Property/Agent-property/Agent-state/Agent-emotional-state','The status of the general temperament and outlook of an agent.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (429,419,1,'Fearful','Property/Agent-property/Agent-state/Agent-emotional-state/Fearful','Feeling apprehension that one may be in danger.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (432,419,1,'Happy','Property/Agent-property/Agent-state/Agent-emotional-state/Happy','Feeling pleased and content.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (905,401,1,'Task-property','Property/Task-property','Something that pertains to a task.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (922,905,1,'Task-event-role','Property/Task-property/Task-event-role','The purpose of an event with respect to the task.');
INSERT INTO `hed_schema_nodes` (`ID`, `ParentID`, `SchemaID`, `Name`, `LongName`, `Description`) VALUES (923,922,1,'Experimental-stimulus','Property/Task-property/Task-event-role/Experimental-stimulus','Part of something designed to elicit a response in the experiment.');

-- C-BIG override: Seven protocol matches exercised by MRI import; C-BIG uses Scan_type.
-- mri_protocol (7 rows)
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1004,NULL,NULL,63,347.0000,667.0000,5.1900,7.6500,NULL,NULL,4.0000,4.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1005,NULL,NULL,44,2400.0000,2400.0000,2.0000,4.0000,1200.0000,1200.0000,0.9700,1.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1006,NULL,NULL,45,3200.0000,3200.0000,384.0000,528.0000,NULL,NULL,1.0000,1.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1007,NULL,NULL,40,2500.0000,2500.0000,27.0000,27.0000,NULL,NULL,4.0000,4.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,130,130,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1008,NULL,NULL,66,10404.0000,14600.0000,88.0000,102.0000,NULL,NULL,2.0000,3.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,25,27,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1009,NULL,NULL,65,10200.0000,13000.0000,88.0000,105.0000,NULL,NULL,2.0000,2.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,65,66,NULL,NULL,NULL,NULL,1);
INSERT INTO `mri_protocol` (`ID`, `CenterID`, `ScannerID`, `Scan_type`, `TR_min`, `TR_max`, `TE_min`, `TE_max`, `TI_min`, `TI_max`, `slice_thickness_min`, `slice_thickness_max`, `xspace_min`, `xspace_max`, `yspace_min`, `yspace_max`, `zspace_min`, `zspace_max`, `xstep_min`, `xstep_max`, `ystep_min`, `ystep_max`, `zstep_min`, `zstep_max`, `time_min`, `time_max`, `image_type`, `series_description_regex`, `PhaseEncodingDirection`, `EchoNumber`, `MriProtocolGroupID`) VALUES (1010,NULL,NULL,64,489.0000,489.0000,3.1900,5.6500,NULL,NULL,4.0000,4.0000,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- mri_protocol_checks_group (1 rows)
INSERT INTO `mri_protocol_checks_group` (`MriProtocolChecksGroupID`, `Name`) VALUES (1,'Default MRI protocol checks group');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- mri_protocol_checks_group_target (1 rows)
INSERT INTO `mri_protocol_checks_group_target` (`MriProtocolChecksGroupTargetID`, `MriProtocolChecksGroupID`, `ProjectID`, `CohortID`, `Visit_label`) VALUES (1,1,NULL,NULL,NULL);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- mri_protocol_group (1 rows)
INSERT INTO `mri_protocol_group` (`MriProtocolGroupID`, `Name`) VALUES (1,'Default MRI protocol group');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- mri_protocol_group_target (1 rows)
INSERT INTO `mri_protocol_group_target` (`MriProtocolGroupTargetID`, `MriProtocolGroupID`, `ProjectID`, `CohortID`, `Visit_label`) VALUES (1,1,NULL,NULL,NULL);

-- C-BIG override: Scan types referenced by the MRI fixtures; C-BIG uses ID / Scan_type.
-- mri_scan_type (8 rows)
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (48,'dti');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (66,'dwi25');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (65,'dwi65');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (63,'fieldmapBOLD');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (41,'flair');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (40,'fMRI');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (44,'t1');
INSERT INTO `mri_scan_type` (`ID`, `Scan_type`) VALUES (45,'t2');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- notification_types (2 rows)
INSERT INTO `notification_types` (`NotificationTypeID`, `Type`, `private`, `Description`) VALUES (22,'mri upload runner',1,'Validation of DICOMS before uploading');
INSERT INTO `notification_types` (`NotificationTypeID`, `Type`, `private`, `Description`) VALUES (23,'mri upload processing class',1,'Validation and execution of DicomTar.pl and TarchiveLoader');

-- C-BIG override: Parameter definitions referenced by the imaging fixtures; imports create additional types.
-- parameter_type (46 rows)
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (13,'slice_thickness','SliceThickness','text','Nominal reconstructed slice thickness (for tomographic imaging) or depth of field (for optical non-tomographic imaging), in mm. DICOM:0018_0050',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (25,'pixel_bandwidth','PixelBandwidth','text','Reciprocal of the total sampling period, in hertz per pixel. DICOM:0018_0095',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (27,'xspace',NULL,'text','xspace magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (28,'xstep',NULL,'text','xstep magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (29,'acquisition_matrix','AcquisitionMatrixPE','text','Dimensions of the acquired frequency/phase data before reconstruction. Multi-valued: frequency rowsfrequency columnsphase rowsphase columns. DICOM:0018_1310',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (33,'study_id','StudyID','text','User or equipment generated Study identifier. DICOM:0020_0010',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (41,'modality','Modality','text','Type of equipment that originally acquired the data used to create images or related objects. DICOM:0008_0060',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (48,'sequence_variant','SequenceVariant','text','Variant of the Scanning Sequence. DICOM:0018_0021',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (53,'mr_acquisition_type','MRAcquisitionType','text','Identification of data encoding scheme. DICOM:0018_0023',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (55,'patient_name','PatientName','text','Set of identifiers used to determine to which candidate the scan belongs to. DICOM:0010_0010',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (59,'number_of_phase_encoding_steps','PhaseEncodingSteps','text','Total number of lines in k-space in the \"y\" direction collected during acquisition. DICOM:0018_0089',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (62,'percent_phase_field_of_view','PercentPhaseFOV','text','Ratio of field of view dimension in phase direction to field of view dimension in frequency direction, expressed as a percent. DICOM:0018_0094',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (72,'software_versions','SoftwareVersions','text','Manufacturers designation of software version of the equipment that produced the composite instances. DICOM:0018_1020',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (73,'spacing_between_slices','SpacingBetweenSlices','text','Spacing between slices, in mm, measured from center-to-center of each slice along the normal to the first image. The sign of the Spacing Between Slices (0018,0088) determines the direction of stacking. The normal is determined by the cross product of the direction cosines of the first row and first column of the first frame, such that a positive spacing indicates slices are stacked behind the first slice and a negative spacing indicates slices are stacked in front of the first slice. DICOM:0018_0088',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (92,'scanning_sequence','ScanningSequence','text','Description of the type of data taken. DICOM:0018_0020',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (103,'phase_encoding_direction','InPlanePhaseEncodingDirectionDICOM','text','The axes of the in-plane phase encoding with respect to the frame. DICOM:0018_1312',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (105,'manufacturer','Manufacturer','text','Manufacturer of the equipment that produced the composite instances. Corresponds to DICOM Tag 0008, 0070 Manufacturer',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (119,'sequence_name','SequenceName','text','Any arbitrary name of a molecular sequence. DICOM:0018_0024',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (124,'series_number','SeriesNumber','text','A number that identifies this Series. DICOM:0020_0011',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (130,'echo_time','EchoTime','text','Time in ms between the middle of the excitation pulse and the peak of the echo produced (kx=0). In the case of segmented k-space, the TE(eff) is the time between the middle of the excitation pulse to the peak of the echo that is used to cover the center of k-space (i.e.,-kx=0, ky=0). DICOM:0018_0081',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (132,'yspace',NULL,'text','yspace magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (141,'manufacturer_model_name','ManufacturersModelName','text','Manufacturer\'s model name of the equipment that produced the composite instances. Corresponds to DICOM Tag 0008, 1090 Manufacturers Model Name',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (147,'dicominfo:image_type','ImageType','text','Image identification characteristics. DICOM:0008_0008',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (152,'repetition_time','RepetitionTime','text','The period of time in msec between the beginning of a pulse sequence and the beginning of the succeeding (essentially identical) pulse sequence. Required except when Scanning Sequence (0018,0020) is EP and Sequence Variant (0018,0021) is not SK.',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (162,'receiving_coil','ReceiveCoilName','text','Name of receive coil used. DICOM:0018_1250',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (165,'sar','SAR','text','Calculated whole body Specific Absorption Rate in watts/kilogram. DICOM:0018_1316',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (177,'patient_position','PatientPosition','text','Description of imaging subject\'s position relative to the equipment. DICOM:0018_5100',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (204,'acquisition_number','AcquisitionNumber','text','A number identifying the single continuous gathering of data over a period of time that resulted in this image or instance, which may include multiple bed positions. This number is not required to be unique across SOP Instances in a series. DICOM:0020_0012',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (211,'percent_sampling','PercentSampling','text','Fraction of acquisition matrix lines acquired, expressed as a percent. DICOM:0018_0093',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (213,'image_orientation_patient','ImageOrientationPatientDICOM','text','The direction cosines of the first row and the first column with respect to the patient. DICOM:0020_0037',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (225,'zspace',NULL,'text','zspace magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (228,'zstep',NULL,'text','zstep magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (234,'protocol_name','ProtocolName','text','Description of the conditions under which the Series was performed. DICOM:0018_1030',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (235,'series_description','SeriesDescription','text','User provided description of the Series. DICOM:0008_103E',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (236,'magnetic_field_strength','MagneticFieldStrength','text','Nominal field strength of MR magnet in Tesla. DICOM:0018_0087',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (251,'study_instance_uid','StudyInstanceUID','text','Unique identifier for the Study. DICOM:0020_000D',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (255,'ystep',NULL,'text','ystep magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (258,'patient:weight','PatientWeight','text','Weight of the patient in kilograms. DICOM:0010_1030',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (265,'imaging_frequency','ImagingFrequency','text','Precession frequency in MHz of the nucleus being imaged. DICOM:0018_0084',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (270,'acquisition:flip_angle','FlipAngle','text','Steady state angle in degrees to which the magnetic vector is flipped from the magnetic vector of the primary field. DICOM:0018_1314',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (279,'series_instance_uid','SeriesInstanceUID','text','Unique identifier for the Series that is part of the Study identified in Study Instance UID (0020,000D), if present, and contains the referenced object instance(s). DICOM:0020_000E',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (297,'dicom_0x0018:el_0x0022','ScanOptions','text','Parameters of scanning sequence. DICOM:0018_0022',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (328,'acquisition_time','AcquisitionTime','text','The time the acquisition of data that resulted in this image started. DICOM:0008_0032',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (334,'time',NULL,'text','time magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (342,'check_pic_filename',NULL,'text','check_pic_filename magically created by NeuroDB::File',NULL,NULL,NULL,'parameter_file',NULL,0,0);
INSERT INTO `parameter_type` (`ParameterTypeID`, `Name`, `Alias`, `Type`, `Description`, `RangeMin`, `RangeMax`, `SourceField`, `SourceFrom`, `SourceCondition`, `Queryable`, `IsFile`) VALUES (366,'device_serial_number','DeviceSerialNumber','text','Manufacturer\'s serial number of the device. DICOM:0018_1000',NULL,NULL,NULL,'parameter_file',NULL,0,0);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- parameter_type_category (2 rows)
INSERT INTO `parameter_type_category` (`ParameterTypeCategoryID`, `Name`, `Type`) VALUES (3,'MRI Variables','Metavars');
INSERT INTO `parameter_type_category` (`ParameterTypeCategoryID`, `Name`, `Type`) VALUES (5,'Electrophysiology Variables','Metavars');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_channel_type (14 rows)
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (1,'EEG','ElectoEncephaloGram: EEG sensors');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (2,'VEOG','Vertical ElectroOculoGram (eyes)');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (3,'HEOG','Horizontal ElectOculoGram');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (5,'ECG','ElectroCardioGram (heart)');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (7,'TRIG','System Triggers');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (12,'MEGGRADAXIAL','MEG axial gradiometer');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (14,'MEGREFMAG','MEG reference magnetometer');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (15,'MEGREFGRADAXIAL','MEG reference axial gradiometer');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (25,'SYSCLOCK','System time showing elapsed time since trial started');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (26,'ADC','Analog to Digital input');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (27,'DAC','Digital to Analog input');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (28,'HLU','Measure position of head and head coils');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (29,'FITERR','Fit error signal from each head localization coil');
INSERT INTO `physiological_channel_type` (`PhysiologicalChannelTypeID`, `ChannelTypeName`, `ChannelDescription`) VALUES (30,'OTHER','Any other type of channel');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_coord_system_name (2 rows)
INSERT INTO `physiological_coord_system_name` (`PhysiologicalCoordSystemNameID`, `Name`, `Orientation`, `Origin`) VALUES (1,'Not registered',NULL,NULL);
INSERT INTO `physiological_coord_system_name` (`PhysiologicalCoordSystemNameID`, `Name`, `Orientation`, `Origin`) VALUES (6,'CTF','ALS','between the ears');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_coord_system_type (3 rows)
INSERT INTO `physiological_coord_system_type` (`PhysiologicalCoordSystemTypeID`, `Name`) VALUES (3,'AnatomicalLandmark');
INSERT INTO `physiological_coord_system_type` (`PhysiologicalCoordSystemTypeID`, `Name`) VALUES (4,'HeadCoil');
INSERT INTO `physiological_coord_system_type` (`PhysiologicalCoordSystemTypeID`, `Name`) VALUES (1,'Not registered');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_coord_system_unit (2 rows)
INSERT INTO `physiological_coord_system_unit` (`PhysiologicalCoordSystemUnitID`, `Name`, `Symbol`) VALUES (1,'Not registered',NULL);
INSERT INTO `physiological_coord_system_unit` (`PhysiologicalCoordSystemUnitID`, `Name`, `Symbol`) VALUES (3,'Centimeter','cm');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_electrode_material (1 rows)
INSERT INTO `physiological_electrode_material` (`PhysiologicalElectrodeMaterialID`, `ElectrodeMaterial`) VALUES (1,'Ag/AgCl');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_electrode_type (1 rows)
INSERT INTO `physiological_electrode_type` (`PhysiologicalElectrodeTypeID`, `ElectrodeType`) VALUES (1,'active/cap');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_modality (2 rows)
INSERT INTO `physiological_modality` (`PhysiologicalModalityID`, `PhysiologicalModality`) VALUES (1,'eeg');
INSERT INTO `physiological_modality` (`PhysiologicalModalityID`, `PhysiologicalModality`) VALUES (2,'meg');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_output_type (1 rows)
INSERT INTO `physiological_output_type` (`PhysiologicalOutputTypeID`, `OutputTypeName`, `OutputTypeDescription`) VALUES (1,'raw','raw dataset');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- physiological_status_type (1 rows)
INSERT INTO `physiological_status_type` (`PhysiologicalStatusTypeID`, `ChannelStatus`) VALUES (1,'good');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- project_cohort_rel (2 rows)
INSERT INTO `project_cohort_rel` (`ProjectCohortRelID`, `ProjectID`, `CohortID`) VALUES (1,1,1);
INSERT INTO `project_cohort_rel` (`ProjectCohortRelID`, `ProjectID`, `CohortID`) VALUES (2,1,2);

-- C-BIG override: Sites referenced by fixture subjects and dataset metadata.
-- psc (4 rows)
INSERT INTO `psc` (`CenterID`, `Name`, `PSCArea`, `Address`, `City`, `StateID`, `ZIP`, `Phone1`, `Phone2`, `Contact1`, `Contact2`, `Alias`, `MRI_alias`, `Account`, `Study_site`) VALUES (1,'Data Coordinating Center','','','',0,'','','','','','DCC','DCC','','Y');
INSERT INTO `psc` (`CenterID`, `Name`, `PSCArea`, `Address`, `City`, `StateID`, `ZIP`, `Phone1`, `Phone2`, `Contact1`, `Contact2`, `Alias`, `MRI_alias`, `Account`, `Study_site`) VALUES (2,'Montreal',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'MTL','MTL',NULL,'Y');
INSERT INTO `psc` (`CenterID`, `Name`, `PSCArea`, `Address`, `City`, `StateID`, `ZIP`, `Phone1`, `Phone2`, `Contact1`, `Contact2`, `Alias`, `MRI_alias`, `Account`, `Study_site`) VALUES (3,'Ottawa',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'OTT','OTT',NULL,'Y');
INSERT INTO `psc` (`CenterID`, `Name`, `PSCArea`, `Address`, `City`, `StateID`, `ZIP`, `Phone1`, `Phone2`, `Contact1`, `Contact2`, `Alias`, `MRI_alias`, `Account`, `Study_site`) VALUES (4,'Rome',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'ROM','ROM',NULL,'Y');

-- C-BIG override: Visits referenced by imaging fixtures; CandID uses the external candidate identifier.
-- session (5 rows)
INSERT INTO `session` (`ID`, `CandID`, `CenterID`, `ProjectID`, `VisitNo`, `Visit_label`, `CohortID`, `Submitted`, `Current_stage`, `Date_stage_change`, `Screening`, `Date_screening`, `Visit`, `Date_visit`, `Date_status_change`, `Approval`, `Date_approval`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `Testdate`, `Hardcopy_request`, `BVLQCStatus`, `BVLQCType`, `BVLQCExclusion`, `QCd`, `MRIQCStatus`, `MRIQCPending`, `MRIQCFirstChangeTime`, `MRIQCLastChangeTime`, `MRICaveat`, `languageID`) VALUES (564,400184,4,3,1,'V3',3,'N','Visit','2016-08-19',NULL,NULL,'Pass','2016-08-19',NULL,NULL,NULL,'Y','2016-08-19','admin','admin','2016-08-19','2019-11-25 13:34:28','-','Complete','Hardcopy',NULL,NULL,'Pass','N','2016-08-15 10:49:46','2016-08-15 10:50:26','false',NULL);
INSERT INTO `session` (`ID`, `CandID`, `CenterID`, `ProjectID`, `VisitNo`, `Visit_label`, `CohortID`, `Submitted`, `Current_stage`, `Date_stage_change`, `Screening`, `Date_screening`, `Visit`, `Date_visit`, `Date_status_change`, `Approval`, `Date_approval`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `Testdate`, `Hardcopy_request`, `BVLQCStatus`, `BVLQCType`, `BVLQCExclusion`, `QCd`, `MRIQCStatus`, `MRIQCPending`, `MRIQCFirstChangeTime`, `MRIQCLastChangeTime`, `MRICaveat`, `languageID`) VALUES (1190,300203,3,1,2,'V3',1,'N','Visit','2016-08-16',NULL,NULL,'In Progress','2016-08-16',NULL,NULL,NULL,'Y','2016-08-16','admin','admin','2016-08-16','2019-11-25 13:34:28','-',NULL,NULL,NULL,NULL,'Pass','N','2016-08-16 15:43:17','2016-08-16 15:43:17','false',NULL);
INSERT INTO `session` (`ID`, `CandID`, `CenterID`, `ProjectID`, `VisitNo`, `Visit_label`, `CohortID`, `Submitted`, `Current_stage`, `Date_stage_change`, `Screening`, `Date_screening`, `Visit`, `Date_visit`, `Date_status_change`, `Approval`, `Date_approval`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `Testdate`, `Hardcopy_request`, `BVLQCStatus`, `BVLQCType`, `BVLQCExclusion`, `QCd`, `MRIQCStatus`, `MRIQCPending`, `MRIQCFirstChangeTime`, `MRIQCLastChangeTime`, `MRICaveat`, `languageID`) VALUES (1283,587630,1,1,2,'V2',1,'N','Visit','2019-11-25',NULL,NULL,'Pass','2016-07-15',NULL,NULL,NULL,'Y','2016-07-15','admin','admin','2016-07-15','2019-11-25 13:34:43','-','Complete',NULL,NULL,NULL,'','N',NULL,NULL,'false',NULL);
INSERT INTO `session` (`ID`, `CandID`, `CenterID`, `ProjectID`, `VisitNo`, `Visit_label`, `CohortID`, `Submitted`, `Current_stage`, `Date_stage_change`, `Screening`, `Date_screening`, `Visit`, `Date_visit`, `Date_status_change`, `Approval`, `Date_approval`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `Testdate`, `Hardcopy_request`, `BVLQCStatus`, `BVLQCType`, `BVLQCExclusion`, `QCd`, `MRIQCStatus`, `MRIQCPending`, `MRIQCFirstChangeTime`, `MRIQCLastChangeTime`, `MRICaveat`, `languageID`) VALUES (1347,300001,2,1,2,'V2',2,'N','Visit','2018-04-18',NULL,NULL,'In Progress','2018-04-18',NULL,NULL,NULL,'Y','2018-04-18','admin','admin','2018-04-18','2019-11-25 13:34:28','-',NULL,NULL,NULL,NULL,'','N',NULL,NULL,'false',NULL);
INSERT INTO `session` (`ID`, `CandID`, `CenterID`, `ProjectID`, `VisitNo`, `Visit_label`, `CohortID`, `Submitted`, `Current_stage`, `Date_stage_change`, `Screening`, `Date_screening`, `Visit`, `Date_visit`, `Date_status_change`, `Approval`, `Date_approval`, `Active`, `Date_active`, `RegisteredBy`, `UserID`, `Date_registered`, `Testdate`, `Hardcopy_request`, `BVLQCStatus`, `BVLQCType`, `BVLQCExclusion`, `QCd`, `MRIQCStatus`, `MRIQCPending`, `MRIQCFirstChangeTime`, `MRIQCLastChangeTime`, `MRICaveat`, `languageID`) VALUES (1411,400168,4,3,2,'V2',1,'N','Visit','2016-08-19',NULL,NULL,'Pass','2016-08-19',NULL,NULL,NULL,'Y','2016-08-19','admin','admin','2016-08-19','2019-11-25 13:34:28','-',NULL,'Hardcopy',NULL,NULL,'Fail','N','2016-08-15 10:39:32','2016-08-15 10:39:32','false',NULL);

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- sex (2 rows)
INSERT INTO `sex` (`Name`) VALUES ('Female');
INSERT INTO `sex` (`Name`) VALUES ('Male');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- visit (3 rows)
INSERT INTO `visit` (`VisitID`, `VisitName`, `VisitLabel`) VALUES (1,'V1','V1');
INSERT INTO `visit` (`VisitID`, `VisitName`, `VisitLabel`) VALUES (2,'V2','V2');
INSERT INTO `visit` (`VisitID`, `VisitName`, `VisitLabel`) VALUES (3,'V3','V3');

-- C-BIG override: Lookup values or parent rows required by the imaging fixtures and importers.
-- visit_project_cohort_rel (6 rows)
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (1,1,1);
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (2,1,2);
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (3,2,1);
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (4,2,2);
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (5,3,1);
INSERT INTO `visit_project_cohort_rel` (`VisitProjectCohortRelID`, `VisitID`, `ProjectCohortRelID`) VALUES (6,3,2);

SET FOREIGN_KEY_CHECKS=1;
