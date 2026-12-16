-- C-BIG override: test the deployed C-BIG schema instead of upstream LORIS SQL.
-- Source: cbigr-test.bic / cbigr_test, MariaDB 10.6.19, captured 2026-12-16.
-- Base tables only; no deployed records, triggers, routines, views, or AUTO_INCREMENT counters.


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `acknowledgements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acknowledgements` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ordering` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `citation_name` varchar(255) DEFAULT NULL,
  `affiliations` text DEFAULT NULL,
  `degrees` text DEFAULT NULL,
  `roles` text DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `present` enum('Yes','No') DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `AppointmentID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned NOT NULL,
  `AppointmentTypeID` int(10) unsigned NOT NULL,
  `StartsAt` datetime NOT NULL,
  PRIMARY KEY (`AppointmentID`),
  KEY `AppointmentTypeID` (`AppointmentTypeID`),
  KEY `SessionID` (`SessionID`),
  CONSTRAINT `appointment_belongsToSession` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `appointment_hasAppointmentType` FOREIGN KEY (`AppointmentTypeID`) REFERENCES `appointment_type` (`AppointmentTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `appointment_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_type` (
  `AppointmentTypeID` int(10) unsigned NOT NULL,
  `Name` varchar(32) NOT NULL,
  PRIMARY KEY (`AppointmentTypeID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_category` (
  `BIDSCategoryID` int(3) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSCategoryName` varchar(10) NOT NULL,
  PRIMARY KEY (`BIDSCategoryID`),
  UNIQUE KEY `BIDSCategoryName` (`BIDSCategoryName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_dataset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_dataset` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Path` varchar(255) NOT NULL,
  `InsertTime` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateTime` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  UNIQUE KEY `bids_dataset_path_unique` (`Path`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_event_dataset_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_event_dataset_mapping` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectID` int(10) unsigned NOT NULL,
  `PropertyName` varchar(50) NOT NULL,
  `PropertyValue` varchar(255) NOT NULL,
  `HEDTagID` int(10) unsigned DEFAULT NULL,
  `TagValue` text DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `HasPairing` tinyint(1) DEFAULT 0,
  `PairRelID` int(10) unsigned DEFAULT NULL,
  `AdditionalMembers` int(10) unsigned DEFAULT 0,
  `TaggedBy` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_bids_event_dataset_mapping_pair` (`PairRelID`),
  KEY `idx_event_dataset_PropertyName_PropertyValue` (`PropertyName`,`PropertyValue`),
  KEY `FK_project_id` (`ProjectID`),
  KEY `FK_dataset_hed_tag_id` (`HEDTagID`),
  KEY `FK_bed_tagged_by_user` (`TaggedBy`),
  CONSTRAINT `FK_bed_tagged_by_user` FOREIGN KEY (`TaggedBy`) REFERENCES `users` (`ID`),
  CONSTRAINT `FK_bids_event_dataset_mapping_pair` FOREIGN KEY (`PairRelID`) REFERENCES `bids_event_dataset_mapping` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_dataset_hed_tag_id` FOREIGN KEY (`HEDTagID`) REFERENCES `hed_schema_nodes` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_project_id` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_event_file_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_event_file_mapping` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `EventFileID` int(10) unsigned NOT NULL,
  `PropertyName` varchar(50) NOT NULL,
  `PropertyValue` varchar(255) NOT NULL,
  `HEDTagID` int(10) unsigned DEFAULT NULL,
  `TagValue` text DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `HasPairing` tinyint(1) DEFAULT 0,
  `PairRelID` int(10) unsigned DEFAULT NULL,
  `AdditionalMembers` int(10) unsigned DEFAULT 0,
  `TaggedBy` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_bids_event_file_mapping_pair` (`PairRelID`),
  KEY `idx_event_file_PropertyName_PropertyValue` (`PropertyName`,`PropertyValue`),
  KEY `FK_event_mapping_file_id` (`EventFileID`),
  KEY `FK_file_hed_tag_id` (`HEDTagID`),
  KEY `FK_bef_tagged_by_user` (`TaggedBy`),
  CONSTRAINT `FK_bef_tagged_by_user` FOREIGN KEY (`TaggedBy`) REFERENCES `users` (`ID`),
  CONSTRAINT `FK_bids_event_file_mapping_pair` FOREIGN KEY (`PairRelID`) REFERENCES `bids_event_file_mapping` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_event_mapping_file_id` FOREIGN KEY (`EventFileID`) REFERENCES `physiological_event_file` (`EventFileID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_file_hed_tag_id` FOREIGN KEY (`HEDTagID`) REFERENCES `hed_schema_nodes` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_export_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_export_files` (
  `BIDSExportedFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSExportFileLevelCategoryID` int(10) unsigned NOT NULL,
  `FileID` int(10) unsigned DEFAULT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `BIDSNonImagingFileCategoryID` int(10) unsigned DEFAULT NULL,
  `BIDSCategoryID` int(3) unsigned DEFAULT NULL,
  `FileType` varchar(12) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  PRIMARY KEY (`BIDSExportedFileID`),
  KEY `FK_bef_BIDSExportFileLevelID` (`BIDSExportFileLevelCategoryID`),
  KEY `FK_bef_FileID` (`FileID`),
  KEY `FK_bef_SessionID` (`SessionID`),
  KEY `FK_bef_BIDSNonImagingFileCategoryID` (`BIDSNonImagingFileCategoryID`),
  KEY `FK_bef_ModalityType` (`BIDSCategoryID`),
  KEY `FK_bef_FileType` (`FileType`),
  CONSTRAINT `FK_bef_BIDSExportFileLevelID` FOREIGN KEY (`BIDSExportFileLevelCategoryID`) REFERENCES `bids_export_file_level_category` (`BIDSExportFileLevelCategoryID`),
  CONSTRAINT `FK_bef_BIDSNonImagingFileCategoryID` FOREIGN KEY (`BIDSNonImagingFileCategoryID`) REFERENCES `bids_export_non_imaging_file_category` (`BIDSNonImagingFileCategoryID`),
  CONSTRAINT `FK_bef_FileID` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`),
  CONSTRAINT `FK_bef_FileType` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`),
  CONSTRAINT `FK_bef_ModalityType` FOREIGN KEY (`BIDSCategoryID`) REFERENCES `bids_category` (`BIDSCategoryID`),
  CONSTRAINT `FK_bef_SessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_export_files_cbig21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_export_files_cbig21` (
  `BIDSExportedFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned DEFAULT NULL,
  `BIDSFileLevel` varchar(12) NOT NULL,
  `FileType` varchar(12) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  `ModalityType` varchar(12) DEFAULT NULL,
  `BehaviouralType` varchar(30) DEFAULT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`BIDSExportedFileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_export_file_level_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_export_file_level_category` (
  `BIDSExportFileLevelCategoryID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSExportFileLevelCategoryName` varchar(12) NOT NULL,
  PRIMARY KEY (`BIDSExportFileLevelCategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_export_level_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_export_level_types` (
  `BIDSFileLevel` varchar(12) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BIDSFileLevel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_export_non_imaging_file_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_export_non_imaging_file_category` (
  `BIDSNonImagingFileCategoryID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSNonImagingFileCategoryName` varchar(40) NOT NULL,
  PRIMARY KEY (`BIDSNonImagingFileCategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_file` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `DatasetID` int(10) unsigned NOT NULL,
  `Path` varchar(255) NOT NULL,
  `Suffix` varchar(50) DEFAULT NULL,
  `Extension` varchar(20) DEFAULT NULL,
  `SourcePath` varchar(255) DEFAULT NULL,
  `InsertTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Blake2bHash` char(128) NOT NULL,
  `Derivative` tinyint(1) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `bids_file_dataset_id_path_unique` (`DatasetID`,`Path`),
  KEY `bids_file_dataset_id_fk_idx` (`DatasetID`),
  CONSTRAINT `bids_file_dataset_id_fk` FOREIGN KEY (`DatasetID`) REFERENCES `bids_dataset` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_file_entity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_file_entity` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned NOT NULL,
  `Key` varchar(20) NOT NULL,
  `Value` varchar(100) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `bids_file_entity_file_id_fk` (`FileID`),
  CONSTRAINT `bids_file_entity_file_id_fk` FOREIGN KEY (`FileID`) REFERENCES `bids_file` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_mri_scan_type_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_mri_scan_type_rel` (
  `MRIScanTypeID` int(10) unsigned NOT NULL,
  `BIDSCategoryID` int(3) unsigned DEFAULT NULL,
  `BIDSScanTypeSubCategoryID` int(3) unsigned DEFAULT NULL,
  `BIDSScanTypeID` int(3) unsigned DEFAULT NULL,
  `BIDSEchoNumber` int(3) unsigned DEFAULT NULL,
  `BIDSPhaseEncodingDirectionID` int(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`MRIScanTypeID`),
  KEY `FK_bids_mri_scan_type_rel` (`MRIScanTypeID`),
  KEY `FK_bids_category` (`BIDSCategoryID`),
  KEY `FK_bids_scan_type_subcategory` (`BIDSScanTypeSubCategoryID`),
  KEY `FK_bids_scan_type` (`BIDSScanTypeID`),
  KEY `FK_bids_phase_encoding_direction` (`BIDSPhaseEncodingDirectionID`),
  CONSTRAINT `FK_bids_category` FOREIGN KEY (`BIDSCategoryID`) REFERENCES `bids_category` (`BIDSCategoryID`),
  CONSTRAINT `FK_bids_mri_scan_type_rel` FOREIGN KEY (`MRIScanTypeID`) REFERENCES `mri_scan_type` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_bids_phase_encoding_direction` FOREIGN KEY (`BIDSPhaseEncodingDirectionID`) REFERENCES `bids_phase_encoding_direction` (`BIDSPhaseEncodingDirectionID`),
  CONSTRAINT `FK_bids_scan_type` FOREIGN KEY (`BIDSScanTypeID`) REFERENCES `bids_scan_type` (`BIDSScanTypeID`),
  CONSTRAINT `FK_bids_scan_type_subcategory` FOREIGN KEY (`BIDSScanTypeSubCategoryID`) REFERENCES `bids_scan_type_subcategory` (`BIDSScanTypeSubCategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_phase_encoding_direction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_phase_encoding_direction` (
  `BIDSPhaseEncodingDirectionID` int(3) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSPhaseEncodingDirectionName` varchar(3) NOT NULL,
  PRIMARY KEY (`BIDSPhaseEncodingDirectionID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_scan_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_scan_type` (
  `BIDSScanTypeID` int(3) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSScanType` varchar(100) NOT NULL,
  PRIMARY KEY (`BIDSScanTypeID`),
  UNIQUE KEY `BIDSScanType` (`BIDSScanType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bids_scan_type_subcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bids_scan_type_subcategory` (
  `BIDSScanTypeSubCategoryID` int(3) unsigned NOT NULL AUTO_INCREMENT,
  `BIDSScanTypeSubCategory` varchar(100) NOT NULL,
  PRIMARY KEY (`BIDSScanTypeSubCategoryID`),
  UNIQUE KEY `BIDSScanTypeSubCategory` (`BIDSScanTypeSubCategory`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container` (
  `ContainerID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Barcode` varchar(40) NOT NULL,
  `ContainerTypeID` int(10) unsigned NOT NULL,
  `Temperature` decimal(5,2) NOT NULL DEFAULT 20.00,
  `ContainerStatusID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned DEFAULT NULL,
  `LotNumber` varchar(40) DEFAULT NULL,
  `ExpirationDate` date DEFAULT NULL,
  `Comments` varchar(255) DEFAULT NULL,
  `DateTimeCreate` datetime NOT NULL DEFAULT current_timestamp(),
  `DateTimeUpdate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ContainerID`),
  UNIQUE KEY `UK_biobank_container_Barcode` (`Barcode`),
  KEY `FK_biobank_container_ContainerTypeID` (`ContainerTypeID`),
  KEY `FK_biobank_container_ContainerStatusID` (`ContainerStatusID`),
  KEY `FK_biobank_container_CurrentCenterID` (`CenterID`),
  CONSTRAINT `FK_biobank_container_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_biobank_container_ContainerStatusID` FOREIGN KEY (`ContainerStatusID`) REFERENCES `biobank_container_status` (`ContainerStatusID`),
  CONSTRAINT `FK_biobank_container_ContainerTypeID` FOREIGN KEY (`ContainerTypeID`) REFERENCES `biobank_container_type` (`ContainerTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_capacity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_capacity` (
  `ContainerCapacityID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Quantity` decimal(10,3) NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ContainerCapacityID`),
  UNIQUE KEY `UK_biobank_container_capacity_Quantity_UnitID` (`Quantity`,`UnitID`),
  KEY `FK_biobank_container_capacity_UnitID` (`UnitID`),
  CONSTRAINT `FK_biobank_container_capacity_UnitID` FOREIGN KEY (`UnitID`) REFERENCES `biobank_unit` (`UnitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_dimension`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_dimension` (
  `ContainerDimensionID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `X` int(10) unsigned NOT NULL,
  `XNumerical` tinyint(1) DEFAULT NULL,
  `Y` int(10) unsigned NOT NULL,
  `YNumerical` tinyint(1) DEFAULT NULL,
  `Z` int(10) unsigned NOT NULL,
  `ZNumerical` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`ContainerDimensionID`),
  UNIQUE KEY `UK_biobank_container_dimension_X_Y_Z` (`X`,`XNumerical`,`Y`,`YNumerical`,`Z`,`ZNumerical`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_parent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_parent` (
  `ContainerID` int(10) unsigned NOT NULL,
  `ParentContainerID` int(10) unsigned NOT NULL,
  `Coordinate` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ContainerID`),
  UNIQUE KEY `UK_biobank_container_parent_ParentContainerID_Coordinate` (`ParentContainerID`,`Coordinate`),
  CONSTRAINT `FK_biobank_container_parent_ContainerID` FOREIGN KEY (`ContainerID`) REFERENCES `biobank_container` (`ContainerID`),
  CONSTRAINT `FK_biobank_container_parent_ParentContainerID` FOREIGN KEY (`ParentContainerID`) REFERENCES `biobank_container` (`ContainerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_project_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_project_rel` (
  `ContainerID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ContainerID`,`ProjectID`),
  KEY `FK_biobank_container_project_rel_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_biobank_container_project_rel_ContainerID` FOREIGN KEY (`ContainerID`) REFERENCES `biobank_container` (`ContainerID`),
  CONSTRAINT `FK_biobank_container_project_rel_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_shipment_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_shipment_rel` (
  `ShipmentID` int(10) unsigned NOT NULL,
  `ContainerID` int(10) unsigned NOT NULL,
  UNIQUE KEY `UK_biobank_container_shipment_rel_ShipmentID_ContainerID` (`ShipmentID`,`ContainerID`),
  KEY `FK_shipment_log_ContainerID` (`ContainerID`),
  CONSTRAINT `FK_shipment_log_ContainerID` FOREIGN KEY (`ContainerID`) REFERENCES `biobank_container` (`ContainerID`),
  CONSTRAINT `FK_shipment_log_ShipmentID` FOREIGN KEY (`ShipmentID`) REFERENCES `shipment` (`ShipmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_status` (
  `ContainerStatusID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(40) NOT NULL,
  PRIMARY KEY (`ContainerStatusID`),
  UNIQUE KEY `UK_biobank_container_status_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_container_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_container_type` (
  `ContainerTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Brand` varchar(50) NOT NULL,
  `ProductNumber` varchar(50) NOT NULL,
  `Label` varchar(40) NOT NULL,
  `Primary` tinyint(1) DEFAULT NULL,
  `ContainerCapacityID` int(10) unsigned DEFAULT NULL,
  `ContainerDimensionID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ContainerTypeID`),
  UNIQUE KEY `UK_biobank_container_type_Brand_ProductNumber` (`Brand`,`ProductNumber`),
  UNIQUE KEY `UK_biobank_container_type_Label` (`Label`),
  KEY `FK_biobank_container_type_CapacityID` (`ContainerCapacityID`),
  KEY `FK_biobank_container_type_DimensionID` (`ContainerDimensionID`),
  CONSTRAINT `FK_biobank_container_type_CapacityID` FOREIGN KEY (`ContainerCapacityID`) REFERENCES `biobank_container_capacity` (`ContainerCapacityID`),
  CONSTRAINT `FK_biobank_container_type_DimensionID` FOREIGN KEY (`ContainerDimensionID`) REFERENCES `biobank_container_dimension` (`ContainerDimensionID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_pool`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_pool` (
  `PoolID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(40) NOT NULL,
  `Quantity` decimal(10,3) NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  PRIMARY KEY (`PoolID`),
  UNIQUE KEY `UK_biobank_pool_Label` (`Label`),
  KEY `FK_biobank_pool_UnitID` (`UnitID`),
  CONSTRAINT `FK_biobank_pool_UnitID` FOREIGN KEY (`UnitID`) REFERENCES `biobank_unit` (`UnitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen` (
  `SpecimenID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ContainerID` int(10) unsigned NOT NULL,
  `SpecimenTypeID` int(10) unsigned NOT NULL,
  `Quantity` decimal(10,3) NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  `SessionID` int(10) unsigned NOT NULL,
  `SampleNumber` int(11) NOT NULL,
  PRIMARY KEY (`SpecimenID`),
  UNIQUE KEY `UK_biobank_specimen_ContainerID` (`ContainerID`),
  KEY `FK_biobank_specimen_SpecimenTypeID` (`SpecimenTypeID`),
  KEY `FK_biobank_specimen_UnitID` (`UnitID`),
  KEY `FK_biobank_specimen_SessionID` (`SessionID`),
  CONSTRAINT `FK_biobank_specimen_ContainerID` FOREIGN KEY (`ContainerID`) REFERENCES `biobank_container` (`ContainerID`),
  CONSTRAINT `FK_biobank_specimen_SessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `FK_biobank_specimen_SpecimenTypeID` FOREIGN KEY (`SpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`),
  CONSTRAINT `FK_biobank_specimen_UnitID` FOREIGN KEY (`UnitID`) REFERENCES `biobank_unit` (`UnitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_analysis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_analysis` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `SpecimenProtocolID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  `ExaminerID` int(10) unsigned NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `Comments` varchar(500) DEFAULT NULL,
  `Data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`SpecimenID`),
  KEY `FK_biobank_specimen_analysis_SpecimenProtocolID` (`SpecimenProtocolID`),
  KEY `FK_biobank_specimen_analysis_CenterID` (`CenterID`),
  KEY `FK_biobank_specimen_analysis_ExaminerID` (`ExaminerID`),
  CONSTRAINT `FK_biobank_specimen_analysis_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_biobank_specimen_analysis_ExaminerID` FOREIGN KEY (`ExaminerID`) REFERENCES `examiners` (`examinerID`),
  CONSTRAINT `FK_biobank_specimen_analysis_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`),
  CONSTRAINT `FK_biobank_specimen_analysis_SpecimenProtocolID` FOREIGN KEY (`SpecimenProtocolID`) REFERENCES `biobank_specimen_protocol` (`SpecimenProtocolID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_attribute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_attribute` (
  `SpecimenAttributeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  `DatatypeID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenAttributeID`),
  UNIQUE KEY `UK_biobank_specimen_attribute_Label` (`Label`),
  KEY `FK_biobank_specimen_attribute_DatatypeID` (`DatatypeID`),
  CONSTRAINT `FK_biobank_specimen_attribute_DatatypeID` FOREIGN KEY (`DatatypeID`) REFERENCES `biobank_specimen_attribute_datatype` (`DatatypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_attribute_datatype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_attribute_datatype` (
  `DatatypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Datatype` varchar(20) NOT NULL,
  PRIMARY KEY (`DatatypeID`),
  UNIQUE KEY `Datatype` (`Datatype`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_collection` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `SpecimenProtocolID` int(10) unsigned NOT NULL,
  `Quantity` decimal(10,3) NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  `ExaminerID` int(10) unsigned NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `Comments` varchar(500) DEFAULT NULL,
  `Data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`SpecimenID`),
  KEY `FK_biobank_specimen_collection_SpecimenProtocolID` (`SpecimenProtocolID`),
  KEY `FK_biobank_specimen_collection_UnitID` (`UnitID`),
  KEY `FK_biobank_specimen_collection_CenterID` (`CenterID`),
  KEY `FK_biobank_specimen_collection_ExaminerID` (`ExaminerID`),
  CONSTRAINT `FK_biobank_specimen_collection_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_biobank_specimen_collection_ExaminerID` FOREIGN KEY (`ExaminerID`) REFERENCES `examiners` (`examinerID`),
  CONSTRAINT `FK_biobank_specimen_collection_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`),
  CONSTRAINT `FK_biobank_specimen_collection_SpecimenProtocolID` FOREIGN KEY (`SpecimenProtocolID`) REFERENCES `biobank_specimen_protocol` (`SpecimenProtocolID`),
  CONSTRAINT `FK_biobank_specimen_collection_UnitID` FOREIGN KEY (`UnitID`) REFERENCES `biobank_unit` (`UnitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_freezethaw`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_freezethaw` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `FreezeThawCycle` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenID`),
  CONSTRAINT `FK_biobank_specimen_freezethaw_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_parent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_parent` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `ParentSpecimenID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenID`,`ParentSpecimenID`),
  KEY `FK_biobank_specimen_parent_ParentSpecimenID` (`ParentSpecimenID`),
  CONSTRAINT `FK_biobank_specimen_parent_ParentSpecimenID` FOREIGN KEY (`ParentSpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`),
  CONSTRAINT `FK_biobank_specimen_parent_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_pool_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_pool_rel` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `PoolID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenID`),
  KEY `FK_biobank_specimen_pool_rel_PoolID` (`PoolID`),
  CONSTRAINT `FK_biobank_specimen_pool_rel_PoolID` FOREIGN KEY (`PoolID`) REFERENCES `biobank_pool` (`PoolID`),
  CONSTRAINT `FK_biobank_specimen_pool_rel_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_preparation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_preparation` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `SpecimenProtocolID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  `ExaminerID` int(10) unsigned NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `Comments` varchar(500) DEFAULT NULL,
  `Data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`SpecimenID`),
  KEY `FK_biobank_specimen_preparation_SpecimenProtocolID` (`SpecimenProtocolID`),
  KEY `FK_biobank_specimen_preparation_CenterID` (`CenterID`),
  KEY `FK_biobank_specimen_preparation_ExaminerID` (`ExaminerID`),
  CONSTRAINT `FK_biobank_specimen_preparation_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_biobank_specimen_preparation_ExaminerID` FOREIGN KEY (`ExaminerID`) REFERENCES `examiners` (`examinerID`),
  CONSTRAINT `FK_biobank_specimen_preparation_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`),
  CONSTRAINT `FK_biobank_specimen_preparation_SpecimenProtocolID` FOREIGN KEY (`SpecimenProtocolID`) REFERENCES `biobank_specimen_protocol` (`SpecimenProtocolID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_process`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_process` (
  `SpecimenProcessID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(50) NOT NULL,
  PRIMARY KEY (`SpecimenProcessID`),
  UNIQUE KEY `UK_biobank_specimen_process_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_project_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_project_rel` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenID`,`ProjectID`),
  KEY `FK_biobank_specimen_project_rel_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_biobank_specimen_project_rel_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`),
  CONSTRAINT `FK_biobank_specimen_project_rel_SpecimenID` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_protocol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_protocol` (
  `SpecimenProtocolID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(100) DEFAULT NULL,
  `SpecimenProcessID` int(10) unsigned NOT NULL,
  `SpecimenTypeID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenProtocolID`),
  UNIQUE KEY `UK_biobank_specimen_protocol_Label_SpecimenProcessID` (`Label`,`SpecimenProcessID`),
  KEY `FK_biobank_specimen_protocol_SpecimenProcessID` (`SpecimenProcessID`),
  KEY `FK_biobank_specimen_protocol_SpecimenTypeID` (`SpecimenTypeID`),
  CONSTRAINT `FK_biobank_specimen_protocol_SpecimenProcessID` FOREIGN KEY (`SpecimenProcessID`) REFERENCES `biobank_specimen_process` (`SpecimenProcessID`),
  CONSTRAINT `FK_biobank_specimen_protocol_SpecimenTypeID` FOREIGN KEY (`SpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_protocol_attribute_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_protocol_attribute_rel` (
  `SpecimenProtocolID` int(10) unsigned NOT NULL,
  `SpecimenAttributeID` int(10) unsigned NOT NULL,
  `Required` tinyint(1) DEFAULT NULL,
  `showInDataTable` tinyint(1) DEFAULT NULL,
  `OrderIndex` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenProtocolID`,`SpecimenAttributeID`),
  UNIQUE KEY `UK_SpecimenProtocolId_OrderIndex` (`SpecimenProtocolID`,`OrderIndex`),
  KEY `FK_biobank_specimen_protocol_attribute_rel_SpecimenAttributeID` (`SpecimenAttributeID`),
  CONSTRAINT `FK_biobank_specimen_protocol_attribute__rel_SpecimenProtocolID` FOREIGN KEY (`SpecimenProtocolID`) REFERENCES `biobank_specimen_protocol` (`SpecimenProtocolID`),
  CONSTRAINT `FK_biobank_specimen_protocol_attribute_rel_SpecimenAttributeID` FOREIGN KEY (`SpecimenAttributeID`) REFERENCES `biobank_specimen_attribute` (`SpecimenAttributeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_type` (
  `SpecimenTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(50) NOT NULL,
  `FreezeThaw` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`SpecimenTypeID`),
  UNIQUE KEY `UK_biobank_specimen_type_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_type_container_type_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_type_container_type_rel` (
  `SpecimenTypeID` int(10) unsigned NOT NULL,
  `ContainerTypeID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenTypeID`,`ContainerTypeID`),
  KEY `FK_biobank_validate_identifier_ContainerTypeID` (`ContainerTypeID`),
  CONSTRAINT `FK_biobank_specimen_type_container_type_rel_SpecimenTypeID` FOREIGN KEY (`SpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`),
  CONSTRAINT `FK_biobank_validate_identifier_ContainerTypeID` FOREIGN KEY (`ContainerTypeID`) REFERENCES `biobank_container_type` (`ContainerTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_type_parent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_type_parent` (
  `SpecimenTypeID` int(10) unsigned NOT NULL,
  `ParentSpecimenTypeID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenTypeID`,`ParentSpecimenTypeID`),
  KEY `FK_biobank_specimen_type_parent_ParentSpecimenTypeID` (`ParentSpecimenTypeID`),
  CONSTRAINT `FK_biobank_specimen_type_parent_ParentSpecimenTypeID` FOREIGN KEY (`ParentSpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`),
  CONSTRAINT `FK_biobank_specimen_type_parent_SpecimenTypeID` FOREIGN KEY (`SpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_specimen_type_unit_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_specimen_type_unit_rel` (
  `SpecimenTypeID` int(10) unsigned NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`SpecimenTypeID`,`UnitID`),
  KEY `FK_biobank_specimen_type_unit_rel_SourceID` (`UnitID`),
  CONSTRAINT `FK_biobank_specimen_type_unit_rel_SourceID` FOREIGN KEY (`UnitID`) REFERENCES `biobank_unit` (`UnitID`),
  CONSTRAINT `FK_biobank_specimen_type_unit_rel_TypeID` FOREIGN KEY (`SpecimenTypeID`) REFERENCES `biobank_specimen_type` (`SpecimenTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `biobank_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biobank_unit` (
  `UnitID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(20) NOT NULL,
  PRIMARY KEY (`UnitID`),
  UNIQUE KEY `Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `PSCID` varchar(255) NOT NULL DEFAULT '',
  `ExternalID` varchar(255) DEFAULT NULL,
  `DoB` date DEFAULT NULL,
  `EDC` date DEFAULT NULL,
  `Sex` varchar(255) DEFAULT NULL,
  `RegistrationCenterID` int(10) unsigned NOT NULL DEFAULT 0,
  `RegistrationProjectID` int(10) unsigned NOT NULL,
  `Ethnicity` varchar(255) DEFAULT NULL,
  `Active` enum('Y','N') NOT NULL DEFAULT 'Y',
  `Date_active` date DEFAULT NULL,
  `RegisteredBy` varchar(255) DEFAULT NULL,
  `UserID` varchar(255) NOT NULL DEFAULT '',
  `Date_registered` date DEFAULT NULL,
  `flagged_caveatemptor` enum('true','false') DEFAULT 'false',
  `flagged_reason` int(6) DEFAULT NULL,
  `flagged_other` varchar(255) DEFAULT NULL,
  `flagged_other_status` enum('not_answered') DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Entity_type` enum('Human','Scanner') NOT NULL DEFAULT 'Human',
  `ProbandSex` varchar(255) DEFAULT NULL,
  `ProbandDoB` date DEFAULT NULL,
  `GUID` varchar(100) DEFAULT NULL,
  `DoD` date DEFAULT NULL,
  PRIMARY KEY (`CandID`),
  UNIQUE KEY `ID` (`ID`),
  UNIQUE KEY `ExternalID` (`ExternalID`),
  KEY `FK_candidate_1` (`RegistrationCenterID`),
  KEY `CandidateActive` (`Active`),
  KEY `FK_candidate_2_idx` (`flagged_reason`),
  KEY `PSCID` (`PSCID`),
  KEY `FK_candidate_RegistrationProjectID` (`RegistrationProjectID`),
  KEY `FK_candidate_sex_1` (`Sex`),
  KEY `FK_candidate_sex_2` (`ProbandSex`),
  CONSTRAINT `FK_candidate_1` FOREIGN KEY (`RegistrationCenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_candidate_2` FOREIGN KEY (`flagged_reason`) REFERENCES `caveat_options` (`ID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_candidate_RegistrationProjectID` FOREIGN KEY (`RegistrationProjectID`) REFERENCES `Project` (`ProjectID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_candidate_sex_1` FOREIGN KEY (`Sex`) REFERENCES `sex` (`Name`) ON UPDATE CASCADE,
  CONSTRAINT `FK_candidate_sex_2` FOREIGN KEY (`ProbandSex`) REFERENCES `sex` (`Name`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_adverse_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_adverse_event` (
  `CandID` int(6) NOT NULL,
  `EventID` varchar(100) DEFAULT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `OnsetDate` date DEFAULT NULL,
  `ResolutionDate` date DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `Unexpected` enum('yes','no') DEFAULT NULL,
  `Severity` enum('mild','moderate','severe') DEFAULT NULL,
  `RelatedToIntervention` enum('yes','no','possible') DEFAULT NULL,
  `Intervention` varchar(500) DEFAULT NULL,
  `Treatment` enum('yes','no') DEFAULT NULL,
  `MedicationOrOtherDetails` varchar(200) DEFAULT NULL,
  `StudyInterventionAction` enum('none','discontinued_study_permanently','discontinued_study_temporarily','discontinued_intervention_permanently','discontinued_intervention_temporarily','modified_intervention','other') DEFAULT NULL,
  `StudyInterventionActionOther` varchar(500) DEFAULT NULL,
  `SeriousAdverseEvent` enum('yes','no') DEFAULT NULL,
  `SAECategorization` enum('death','life_threatening_event','hospitalization','disability','required_intervention','congenital_anomaly','other') DEFAULT NULL,
  `DeathDate` date DEFAULT NULL,
  `CategorizationOtherSpecify` varchar(500) DEFAULT NULL,
  `RelevantTests` varchar(500) DEFAULT NULL,
  `RelevantHistory` varchar(500) DEFAULT NULL,
  `FinalOutcome` enum('recovered','recovering','not_recovered','recovered_with_sequelae','died','unknown') DEFAULT NULL,
  `Examiner` int(10) unsigned DEFAULT NULL,
  `ValidEvent` enum('yes','no') NOT NULL DEFAULT 'yes',
  `DateInserted` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CandID`,`DateInserted`),
  UNIQUE KEY `eventID` (`CandID`,`EventID`),
  KEY `FK_candidate_adverse_event_2` (`Examiner`),
  KEY `FK_candidate_adverse_event_3` (`ProjectID`),
  CONSTRAINT `FK_candidate_adverse_event_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_candidate_adverse_event_2` FOREIGN KEY (`Examiner`) REFERENCES `examiners` (`examinerID`),
  CONSTRAINT `FK_candidate_adverse_event_3` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_consent_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_consent_history` (
  `CandidateConsentHistoryID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `EntryDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `DateGiven` date DEFAULT NULL,
  `DateWithdrawn` date DEFAULT NULL,
  `PSCID` varchar(255) NOT NULL,
  `ConsentName` varchar(255) NOT NULL,
  `ConsentLabel` varchar(255) NOT NULL,
  `Status` enum('yes','no','not_applicable') DEFAULT NULL,
  `EntryStaff` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CandidateConsentHistoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_consent_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_consent_rel` (
  `CandidateID` int(6) NOT NULL,
  `ConsentID` int(10) unsigned NOT NULL,
  `Status` enum('yes','no','not_applicable') DEFAULT NULL,
  `DateGiven` date DEFAULT NULL,
  `DateWithdrawn` date DEFAULT NULL,
  PRIMARY KEY (`CandidateID`,`ConsentID`),
  KEY `FK_candidate_consent_rel_ConsentID` (`ConsentID`),
  CONSTRAINT `FK_candidate_consent_rel_CandidateID` FOREIGN KEY (`CandidateID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_candidate_consent_rel_ConsentID` FOREIGN KEY (`ConsentID`) REFERENCES `consent` (`ConsentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_diagnosis_evolution_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_diagnosis_evolution_rel` (
  `CandID` int(6) NOT NULL,
  `DxEvolutionID` int(10) unsigned NOT NULL,
  `Diagnosis` text DEFAULT NULL,
  `Confirmed` enum('Y','N') DEFAULT NULL,
  `LastUpdate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CandID`,`DxEvolutionID`),
  KEY `FK_candidate_diagnosis_evolution_rel_DxEvolutionID` (`DxEvolutionID`),
  CONSTRAINT `FK_candidate_diagnosis_evolution_rel_CandID` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_candidate_diagnosis_evolution_rel_DxEvolutionID` FOREIGN KEY (`DxEvolutionID`) REFERENCES `diagnosis_evolution` (`DxEvolutionID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_diagnosis_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_diagnosis_rel` (
  `CandID` int(6) NOT NULL,
  `DiagnosisID` int(4) unsigned NOT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  `DateUpdated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Familial` enum('Yes','No','Unknown') DEFAULT 'Unknown',
  PRIMARY KEY (`CandID`,`DiagnosisID`),
  KEY `FK_candidate_diagnosis_rel_2` (`DiagnosisID`),
  CONSTRAINT `FK_candidate_diagnosis_rel_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_candidate_diagnosis_rel_2` FOREIGN KEY (`DiagnosisID`) REFERENCES `diagnosis` (`DiagnosisID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `candidate_project_extid_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_project_extid_rel` (
  `CandID` int(6) NOT NULL DEFAULT 0,
  `ProjectExternalID` int(4) NOT NULL DEFAULT 1,
  `ExtStudyID` varchar(255) NOT NULL,
  `DateUpdated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Comment` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`CandID`,`ProjectExternalID`,`ExtStudyID`),
  KEY `FK_candidate_project_extid_rel_2` (`ProjectExternalID`),
  CONSTRAINT `FK_candidate_project_extid_rel_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_candidate_project_extid_rel_2` FOREIGN KEY (`ProjectExternalID`) REFERENCES `Project_external` (`ProjectExternalID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `caveat_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caveat_options` (
  `ID` int(6) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `certification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certification` (
  `certID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `examinerID` int(10) unsigned NOT NULL DEFAULT 0,
  `date_cert` date DEFAULT NULL,
  `visit_label` varchar(255) DEFAULT NULL,
  `testID` int(10) unsigned NOT NULL,
  `pass` enum('not_certified','in_training','certified') DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`certID`,`testID`),
  KEY `FK_certifcation_1` (`testID`),
  KEY `FK_certifcation_2` (`examinerID`),
  CONSTRAINT `FK_certifcation_1` FOREIGN KEY (`testID`) REFERENCES `test_names` (`ID`),
  CONSTRAINT `FK_certifcation_2` FOREIGN KEY (`examinerID`) REFERENCES `examiners` (`examinerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `certification_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certification_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `col` varchar(255) NOT NULL DEFAULT '',
  `old` text DEFAULT NULL,
  `old_date` date DEFAULT NULL,
  `new` text DEFAULT NULL,
  `new_date` date DEFAULT NULL,
  `primaryCols` varchar(255) DEFAULT 'certID',
  `primaryVals` text DEFAULT NULL,
  `testID` int(3) DEFAULT NULL,
  `visit_label` varchar(255) DEFAULT NULL,
  `changeDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `userID` varchar(255) NOT NULL DEFAULT '',
  `type` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='primaryVals should always contain a valid certID from the certification table';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `certification_training`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certification_training` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `TestID` int(10) unsigned NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Content` text DEFAULT NULL,
  `TrainingType` enum('text','pdf','video','quiz') NOT NULL,
  `OrderNumber` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_certification_training` (`TestID`),
  CONSTRAINT `FK_certification_training` FOREIGN KEY (`TestID`) REFERENCES `test_names` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `certification_training_quiz_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certification_training_quiz_answers` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `QuestionID` int(10) unsigned NOT NULL,
  `Answer` varchar(255) NOT NULL,
  `Correct` tinyint(1) NOT NULL,
  `OrderNumber` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_certification_training_quiz_answers` (`QuestionID`),
  CONSTRAINT `FK_certification_training_quiz_answers` FOREIGN KEY (`QuestionID`) REFERENCES `certification_training_quiz_questions` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `certification_training_quiz_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certification_training_quiz_questions` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `TestID` int(10) unsigned NOT NULL,
  `Question` varchar(255) NOT NULL,
  `OrderNumber` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_certification_training_quiz_questions` (`TestID`),
  CONSTRAINT `FK_certification_training_quiz_questions` FOREIGN KEY (`TestID`) REFERENCES `test_names` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CNV`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CNV` (
  `CNVID` bigint(20) NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Type` enum('gain','loss','unknown') DEFAULT NULL,
  `EventName` varchar(255) DEFAULT NULL,
  `Common_CNV` enum('Y','N') DEFAULT NULL,
  `Characteristics` enum('Benign','Pathogenic','Unknown') DEFAULT NULL,
  `CopyNumChange` int(11) DEFAULT NULL,
  `Inheritance` enum('de novo','NA','unclassified','unknown','maternal','paternal') DEFAULT NULL,
  `ArrayReport` enum('Normal','Abnormal','Pending','Uncertain') DEFAULT NULL,
  `Markers` varchar(255) DEFAULT NULL,
  `ArrayReportDetail` varchar(255) DEFAULT NULL,
  `ValidationMethod` varchar(50) DEFAULT NULL,
  `PlatformID` bigint(20) DEFAULT NULL,
  `Chromosome` varchar(255) DEFAULT NULL,
  `Strand` varchar(255) DEFAULT NULL,
  `EndLoc` int(11) DEFAULT NULL,
  `StartLoc` int(11) DEFAULT NULL,
  `Symbol` varchar(255) DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `NCBIID` varchar(255) DEFAULT NULL,
  `OfficialSymbol` varchar(255) DEFAULT NULL,
  `OfficialName` text DEFAULT NULL,
  PRIMARY KEY (`CNVID`),
  KEY `PlatformID` (`PlatformID`),
  KEY `CandID` (`CandID`),
  KEY `index4` (`Chromosome`,`StartLoc`,`EndLoc`,`Strand`),
  CONSTRAINT `CNV_ibfk_1` FOREIGN KEY (`PlatformID`) REFERENCES `genotyping_platform` (`PlatformID`),
  CONSTRAINT `CNV_ibfk_3` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cohort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cohort` (
  `CohortID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `useEDC` tinyint(1) DEFAULT NULL,
  `WindowDifference` enum('optimal','battery') DEFAULT NULL,
  `RecruitmentTarget` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`CohortID`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Stores Subprojects used in Loris';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Config` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ConfigID` int(11) NOT NULL,
  `Value` text DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_Config_1_idx` (`ConfigID`),
  CONSTRAINT `fk_Config_1` FOREIGN KEY (`ConfigID`) REFERENCES `ConfigSettings` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ConfigSettings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConfigSettings` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `Visible` tinyint(1) DEFAULT 0,
  `AllowMultiple` tinyint(1) DEFAULT 0,
  `DataType` enum('text','boolean','email','instrument','textarea','scan_type','date_format','lookup_center','path','web_path','log_level') DEFAULT NULL,
  `Parent` int(11) DEFAULT NULL,
  `Label` varchar(255) DEFAULT NULL,
  `OrderNumber` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `conflicts_resolved`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conflicts_resolved` (
  `ResolvedID` int(10) NOT NULL AUTO_INCREMENT,
  `UserID` varchar(255) NOT NULL,
  `ResolutionTimestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `User1` varchar(255) DEFAULT NULL,
  `User2` varchar(255) DEFAULT NULL,
  `TestName` varchar(255) NOT NULL,
  `ExtraKeyColumn` varchar(255) DEFAULT NULL,
  `ExtraKey1` varchar(255) NOT NULL DEFAULT '',
  `ExtraKey2` varchar(255) NOT NULL DEFAULT '',
  `FieldName` varchar(255) NOT NULL,
  `CommentId1` varchar(255) NOT NULL,
  `CommentId2` varchar(255) NOT NULL,
  `OldValue1` text DEFAULT NULL,
  `OldValue2` text DEFAULT NULL,
  `NewValue` text DEFAULT NULL,
  `ConflictID` int(10) DEFAULT NULL,
  PRIMARY KEY (`ResolvedID`),
  UNIQUE KEY `ConflictID` (`ConflictID`),
  KEY `fk_conflicts_resolved_flag1` (`CommentId1`),
  KEY `fk_conflicts_resolved_flag2` (`CommentId2`),
  CONSTRAINT `fk_conflicts_resolved_flag1` FOREIGN KEY (`CommentId1`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_conflicts_resolved_flag2` FOREIGN KEY (`CommentId2`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `conflicts_unresolved`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conflicts_unresolved` (
  `ConflictID` int(10) NOT NULL AUTO_INCREMENT,
  `TestName` varchar(255) NOT NULL,
  `ExtraKeyColumn` varchar(255) DEFAULT NULL,
  `ExtraKey1` varchar(255) NOT NULL,
  `ExtraKey2` varchar(255) NOT NULL,
  `FieldName` varchar(255) NOT NULL,
  `CommentId1` varchar(255) NOT NULL,
  `Value1` text DEFAULT NULL,
  `CommentId2` varchar(255) NOT NULL,
  `Value2` text DEFAULT NULL,
  PRIMARY KEY (`ConflictID`),
  KEY `fk_conflicts_unresolved_flag1` (`CommentId1`),
  KEY `fk_conflicts_unresolved_flag2` (`CommentId2`),
  CONSTRAINT `fk_conflicts_unresolved_flag1` FOREIGN KEY (`CommentId1`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_conflicts_unresolved_flag2` FOREIGN KEY (`CommentId2`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `consent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consent` (
  `ConsentID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Label` varchar(255) NOT NULL,
  `ConsentGroupID` int(10) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`ConsentID`),
  UNIQUE KEY `Name` (`Name`),
  UNIQUE KEY `Label` (`Label`),
  KEY `FK_consent_ConsentGroupID` (`ConsentGroupID`),
  CONSTRAINT `FK_consent_ConsentGroupID` FOREIGN KEY (`ConsentGroupID`) REFERENCES `consent_group` (`ConsentGroupID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `consent_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consent_group` (
  `ConsentGroupID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`ConsentGroupID`),
  UNIQUE KEY `Name` (`Name`),
  UNIQUE KEY `Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `consent_info_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consent_info_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `entry_staff` varchar(255) DEFAULT NULL,
  `data_entry_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `study_consent` enum('yes','no','not_answered') DEFAULT NULL,
  `study_consent_date` date DEFAULT NULL,
  `study_consent_withdrawal` date DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`),
  KEY `fk_consent_info_history_candidate` (`CandID`),
  CONSTRAINT `fk_consent_info_history_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_queries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_queries` (
  `QueryID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Query` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`Query`)),
  PRIMARY KEY (`QueryID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_query_names`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_query_names` (
  `QueryID` int(10) unsigned NOT NULL,
  `UserID` int(10) unsigned NOT NULL,
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`QueryID`,`UserID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `dataquery_query_names_ibfk_1` FOREIGN KEY (`QueryID`) REFERENCES `dataquery_queries` (`QueryID`),
  CONSTRAINT `dataquery_query_names_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_run_queries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_run_queries` (
  `RunID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `QueryID` int(10) unsigned DEFAULT NULL,
  `UserID` int(10) unsigned DEFAULT NULL,
  `RunTime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`RunID`),
  KEY `QueryID` (`QueryID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `dataquery_run_queries_ibfk_1` FOREIGN KEY (`QueryID`) REFERENCES `dataquery_queries` (`QueryID`),
  CONSTRAINT `dataquery_run_queries_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_run_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_run_results` (
  `RunID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL,
  `RowData` longtext DEFAULT NULL,
  PRIMARY KEY (`RunID`,`CandID`),
  KEY `CandID` (`CandID`),
  CONSTRAINT `dataquery_run_results_ibfk_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `dataquery_run_results_ibfk_2` FOREIGN KEY (`RunID`) REFERENCES `dataquery_run_queries` (`RunID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_shared_queries_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_shared_queries_rel` (
  `QueryID` int(10) unsigned DEFAULT NULL,
  `SharedBy` int(10) unsigned DEFAULT NULL,
  UNIQUE KEY `unique_share` (`QueryID`,`SharedBy`),
  KEY `SharedBy` (`SharedBy`),
  CONSTRAINT `dataquery_shared_queries_rel_ibfk_1` FOREIGN KEY (`QueryID`) REFERENCES `dataquery_queries` (`QueryID`),
  CONSTRAINT `dataquery_shared_queries_rel_ibfk_2` FOREIGN KEY (`SharedBy`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_starred_queries_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_starred_queries_rel` (
  `QueryID` int(10) unsigned DEFAULT NULL,
  `StarredBy` int(10) unsigned DEFAULT NULL,
  UNIQUE KEY `unique_pin` (`QueryID`,`StarredBy`),
  KEY `StarredBy` (`StarredBy`),
  CONSTRAINT `dataquery_starred_queries_rel_ibfk_1` FOREIGN KEY (`QueryID`) REFERENCES `dataquery_queries` (`QueryID`),
  CONSTRAINT `dataquery_starred_queries_rel_ibfk_2` FOREIGN KEY (`StarredBy`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dataquery_study_queries_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dataquery_study_queries_rel` (
  `QueryID` int(10) unsigned DEFAULT NULL,
  `PinnedBy` int(10) unsigned DEFAULT NULL,
  `Name` varchar(255) NOT NULL,
  `PinType` enum('topquery','dashboard') DEFAULT NULL,
  UNIQUE KEY `unique_pin` (`QueryID`,`PinType`),
  KEY `PinnedBy` (`PinnedBy`),
  CONSTRAINT `dataquery_study_queries_rel_ibfk_1` FOREIGN KEY (`QueryID`) REFERENCES `dataquery_queries` (`QueryID`),
  CONSTRAINT `dataquery_study_queries_rel_ibfk_2` FOREIGN KEY (`PinnedBy`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_release`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_release` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) DEFAULT NULL,
  `version` varchar(255) DEFAULT NULL,
  `upload_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_release_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_release_permissions` (
  `userid` int(10) unsigned NOT NULL,
  `data_release_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`userid`,`data_release_id`),
  KEY `FK_userid` (`userid`),
  KEY `FK_data_release_id` (`data_release_id`),
  CONSTRAINT `FK_data_release_id` FOREIGN KEY (`data_release_id`) REFERENCES `data_release` (`id`),
  CONSTRAINT `FK_userid` FOREIGN KEY (`userid`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `diagnosis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnosis` (
  `DiagnosisID` int(4) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Abbreviation` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`DiagnosisID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `diagnosis_evolution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnosis_evolution` (
  `DxEvolutionID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  `visitLabel` varchar(255) DEFAULT NULL,
  `instrumentName` varchar(255) DEFAULT NULL,
  `sourceField` varchar(255) DEFAULT NULL,
  `orderNumber` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`DxEvolutionID`),
  UNIQUE KEY `Name` (`Name`),
  KEY `FK_diagnosis_evolution_ProjectID` (`ProjectID`),
  KEY `FK_diagnosis_evolution_instrumentName` (`instrumentName`),
  CONSTRAINT `FK_diagnosis_evolution_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_diagnosis_evolution_instrumentName` FOREIGN KEY (`instrumentName`) REFERENCES `test_names` (`Test_name`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `diagnosis_ICD`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnosis_ICD` (
  `ICD_10_Name` text NOT NULL,
  `ICD_10_CODE` varchar(10) NOT NULL,
  `CBIG_DiagnosisID` int(4) unsigned NOT NULL,
  PRIMARY KEY (`CBIG_DiagnosisID`),
  CONSTRAINT `FK_ICD_Diagnosis_id` FOREIGN KEY (`CBIG_DiagnosisID`) REFERENCES `diagnosis` (`DiagnosisID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `document_repository`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_repository` (
  `record_id` int(11) NOT NULL AUTO_INCREMENT,
  `PSCID` varchar(255) DEFAULT NULL,
  `Instrument` varchar(255) DEFAULT NULL,
  `visitLabel` varchar(255) DEFAULT NULL,
  `Date_taken` date DEFAULT NULL,
  `Date_uploaded` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Data_dir` varchar(255) DEFAULT NULL,
  `File_name` varchar(255) DEFAULT NULL,
  `File_type` varchar(20) DEFAULT NULL,
  `version` varchar(20) DEFAULT NULL,
  `File_size` bigint(20) unsigned DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `For_site` int(2) DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `multipart` enum('Yes','No') DEFAULT NULL,
  `EARLI` tinyint(1) DEFAULT 0,
  `hide_video` tinyint(1) DEFAULT 0,
  `File_category` int(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  KEY `fk_document_repository_1_idx` (`File_category`),
  CONSTRAINT `fk_document_repository_1` FOREIGN KEY (`File_category`) REFERENCES `document_repository_categories` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `document_repository_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_repository_categories` (
  `id` int(3) unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) DEFAULT NULL,
  `parent_id` int(3) DEFAULT 0,
  `comments` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dqt_export_event_genomics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dqt_export_event_genomics` (
  `GenomicsCatalogueID` int(10) unsigned NOT NULL,
  `Tier` enum('open','registered','controlled') NOT NULL,
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`GenomicsCatalogueID`,`Tier`),
  CONSTRAINT `dqt_export_event_genomics_ibfk_1` FOREIGN KEY (`GenomicsCatalogueID`) REFERENCES `genomics_catalogue` (`GenomicsCatalogueID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dqt_export_event_instrument`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dqt_export_event_instrument` (
  `FlagID` int(10) unsigned NOT NULL,
  `Tier` enum('open','registered','controlled') NOT NULL,
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`FlagID`,`Tier`),
  CONSTRAINT `dqt_export_event_instrument_ibfk_1` FOREIGN KEY (`FlagID`) REFERENCES `flag` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dqt_export_event_ipsc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dqt_export_event_ipsc` (
  `IPSCID` int(10) unsigned NOT NULL,
  `Tier` enum('open','registered','controlled') NOT NULL,
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`IPSCID`,`Tier`),
  CONSTRAINT `dqt_export_event_ipsc_ibfk_1` FOREIGN KEY (`IPSCID`) REFERENCES `ipsc` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dqt_export_event_mri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dqt_export_event_mri` (
  `FileID` int(10) unsigned NOT NULL,
  `Tier` enum('open','registered','controlled') NOT NULL,
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`FileID`,`Tier`),
  CONSTRAINT `dqt_export_event_mri_ibfk_1` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `dqt_export_event_specimen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dqt_export_event_specimen` (
  `SpecimenID` int(10) unsigned NOT NULL,
  `Tier` enum('open','registered','controlled') NOT NULL,
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`SpecimenID`,`Tier`),
  CONSTRAINT `dqt_export_event_specimen_ibfk_1` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `electrophysiology_uploader`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `electrophysiology_uploader` (
  `UploadID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UploadedBy` varchar(255) NOT NULL,
  `UploadDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UploadLocation` varchar(255) NOT NULL,
  `Status` enum('Not Started','Extracted','In Progress','Complete','Failed','Archived') DEFAULT 'Not Started',
  `SessionID` int(10) unsigned DEFAULT NULL,
  `Checksum` varchar(40) DEFAULT NULL,
  `MetaData` text DEFAULT NULL,
  PRIMARY KEY (`UploadID`),
  KEY `SessionID` (`SessionID`),
  KEY `FK_eegupload_UploadedBy` (`UploadedBy`),
  CONSTRAINT `FK_eegupload_SessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `FK_eegupload_UploadedBy` FOREIGN KEY (`UploadedBy`) REFERENCES `users` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ephys_browser_file_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ephys_browser_file_type` (
  `Type` varchar(12) NOT NULL,
  PRIMARY KEY (`Type`),
  CONSTRAINT `FK_ephys_browser_file_type` FOREIGN KEY (`Type`) REFERENCES `ImagingFileTypes` (`type`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `examiners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examiners` (
  `examinerID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) DEFAULT NULL,
  `radiologist` tinyint(1) NOT NULL DEFAULT 0,
  `LabTechnician` tinyint(1) NOT NULL DEFAULT 0,
  `userID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`examinerID`),
  UNIQUE KEY `unique_examiner` (`full_name`,`userID`),
  UNIQUE KEY `FK_examiners_2` (`userID`),
  CONSTRAINT `FK_examiners_2` FOREIGN KEY (`userID`) REFERENCES `users` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `examiners_psc_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examiners_psc_rel` (
  `examinerID` int(10) unsigned NOT NULL,
  `centerID` int(10) unsigned NOT NULL,
  `active` enum('Y','N') NOT NULL DEFAULT 'Y',
  `pending_approval` enum('Y','N') NOT NULL DEFAULT 'N',
  PRIMARY KEY (`examinerID`,`centerID`),
  KEY `FK_examiners_psc_rel_2` (`centerID`),
  CONSTRAINT `FK_examiners_psc_rel_1` FOREIGN KEY (`examinerID`) REFERENCES `examiners` (`examinerID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_examiners_psc_rel_2` FOREIGN KEY (`centerID`) REFERENCES `psc` (`CenterID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ExternalLinks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ExternalLinks` (
  `LinkID` int(11) NOT NULL AUTO_INCREMENT,
  `LinkTypeID` int(11) DEFAULT NULL,
  `LinkText` varchar(255) NOT NULL,
  `LinkURL` varchar(255) NOT NULL,
  PRIMARY KEY (`LinkID`),
  KEY `LinkTypeID` (`LinkTypeID`),
  CONSTRAINT `ExternalLinks_ibfk_1` FOREIGN KEY (`LinkTypeID`) REFERENCES `ExternalLinkTypes` (`LinkTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ExternalLinkTypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ExternalLinkTypes` (
  `LinkTypeID` int(11) NOT NULL AUTO_INCREMENT,
  `LinkType` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`LinkTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `family`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `family` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `FamilyID` int(6) NOT NULL,
  `CandID` int(6) NOT NULL,
  `Relationship_type` enum('adoptive_child','adoptive_father','adoptive_mother','adoptive_sibling','biological_child','biological_father','biological_mother','biological_sibling','foster_child','foster_father','foster_mother','foster_sibling','proband','step_child','step_father','step_mother','step_sibling','other','half_sibling','1st_cousin') DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_family_candidate` (`CandID`),
  CONSTRAINT `fk_family_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_bvl_entry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_bvl_entry` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `FeedbackID` int(11) unsigned DEFAULT NULL,
  `Comment` text DEFAULT NULL,
  `UserID` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_feedback_bvl_entry_1` (`FeedbackID`),
  CONSTRAINT `FK_feedback_bvl_entry_1` FOREIGN KEY (`FeedbackID`) REFERENCES `feedback_bvl_thread` (`FeedbackID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_bvl_thread`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_bvl_thread` (
  `FeedbackID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `SessionID` int(11) unsigned DEFAULT NULL,
  `CommentID` varchar(255) DEFAULT NULL,
  `Feedback_level` enum('profile','visit','instrument') NOT NULL DEFAULT 'profile',
  `Feedback_type` int(11) unsigned DEFAULT NULL,
  `Public` enum('N','Y') NOT NULL DEFAULT 'N',
  `Status` enum('opened','answered','closed','comment') NOT NULL DEFAULT 'opened',
  `Active` enum('N','Y') NOT NULL DEFAULT 'N',
  `Date_taken` date DEFAULT NULL,
  `UserID` varchar(255) NOT NULL DEFAULT '',
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `FieldName` text DEFAULT NULL,
  PRIMARY KEY (`FeedbackID`),
  KEY `FK_feedback_bvl_thread_1` (`Feedback_type`),
  KEY `FeedbackCandidate` (`CandID`),
  KEY `fk_feedback_bvl_thread_flag` (`CommentID`),
  CONSTRAINT `FK_feedback_bvl_thread_1` FOREIGN KEY (`Feedback_type`) REFERENCES `feedback_bvl_type` (`Feedback_type`),
  CONSTRAINT `fk_feedback_bvl_thread_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_feedback_bvl_thread_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_bvl_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_bvl_type` (
  `Feedback_type` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL DEFAULT '',
  `Description` text DEFAULT NULL,
  PRIMARY KEY (`Feedback_type`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_mri_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_mri_comments` (
  `CommentID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned DEFAULT NULL,
  `SeriesUID` varchar(64) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `CommentTypeID` int(11) unsigned NOT NULL DEFAULT 0,
  `PredefinedCommentID` int(11) unsigned DEFAULT NULL,
  `Comment` text DEFAULT NULL,
  `ChangeTime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `PhaseEncodingDirection` varchar(3) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  KEY `FK_feedback_mri_comments_1` (`CommentTypeID`),
  KEY `FK_feedback_mri_comments_2` (`PredefinedCommentID`),
  KEY `FK_feedback_mri_comments_3` (`FileID`),
  KEY `FK_feedback_mri_comments_4` (`SessionID`),
  CONSTRAINT `FK_feedback_mri_comments_1` FOREIGN KEY (`CommentTypeID`) REFERENCES `feedback_mri_comment_types` (`CommentTypeID`),
  CONSTRAINT `FK_feedback_mri_comments_2` FOREIGN KEY (`PredefinedCommentID`) REFERENCES `feedback_mri_predefined_comments` (`PredefinedCommentID`),
  CONSTRAINT `FK_feedback_mri_comments_3` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`),
  CONSTRAINT `FK_feedback_mri_comments_4` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_mri_comment_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_mri_comment_types` (
  `CommentTypeID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `CommentName` varchar(255) NOT NULL DEFAULT '',
  `CommentType` enum('volume','visit') NOT NULL DEFAULT 'volume',
  `CommentStatusField` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`CommentTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `feedback_mri_predefined_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_mri_predefined_comments` (
  `PredefinedCommentID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `CommentTypeID` int(11) unsigned NOT NULL DEFAULT 0,
  `Comment` text NOT NULL,
  PRIMARY KEY (`PredefinedCommentID`),
  KEY `CommentType` (`CommentTypeID`),
  CONSTRAINT `FK_feedback_mri_predefined_comments_1` FOREIGN KEY (`CommentTypeID`) REFERENCES `feedback_mri_comment_types` (`CommentTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `files` (
  `FileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned NOT NULL DEFAULT 0,
  `File` varchar(255) NOT NULL DEFAULT '',
  `SeriesUID` varchar(64) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `CoordinateSpace` varchar(255) DEFAULT NULL,
  `OutputType` varchar(255) NOT NULL DEFAULT '',
  `AcquisitionProtocolID` int(10) unsigned DEFAULT NULL,
  `FileType` varchar(12) DEFAULT NULL,
  `InsertedByUserID` varchar(255) NOT NULL DEFAULT '',
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  `SourcePipeline` varchar(255) DEFAULT NULL,
  `PipelineDate` date DEFAULT NULL,
  `SourceFileID` int(10) unsigned DEFAULT 0,
  `ProcessProtocolID` int(11) unsigned DEFAULT NULL,
  `Caveat` tinyint(1) DEFAULT NULL,
  `TarchiveSource` int(11) DEFAULT NULL,
  `ScannerID` int(10) unsigned DEFAULT NULL,
  `AcqOrderPerModality` int(11) DEFAULT NULL,
  `HrrtArchiveID` int(11) DEFAULT NULL,
  `AcquisitionDate` date DEFAULT NULL,
  `PhaseEncodingDirection` varchar(5) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  `BidsInfoID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`FileID`),
  KEY `file` (`File`),
  KEY `sessionid` (`SessionID`),
  KEY `outputtype` (`OutputType`),
  KEY `filetype_outputtype` (`FileType`,`OutputType`),
  KEY `AcquiIndex` (`AcquisitionProtocolID`,`SessionID`),
  KEY `scannerid` (`ScannerID`),
  KEY `tarchivesource` (`TarchiveSource`),
  KEY `FK_files_3` (`SourceFileID`),
  KEY `FK_files_4` (`ProcessProtocolID`),
  KEY `FK_files_HrrtArchiveID_1` (`HrrtArchiveID`),
  KEY `files_bids_info_id_fk_idx` (`BidsInfoID`),
  CONSTRAINT `FK_files_1` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `FK_files_2` FOREIGN KEY (`AcquisitionProtocolID`) REFERENCES `mri_scan_type` (`ID`),
  CONSTRAINT `FK_files_3` FOREIGN KEY (`SourceFileID`) REFERENCES `files` (`FileID`),
  CONSTRAINT `FK_files_4` FOREIGN KEY (`ProcessProtocolID`) REFERENCES `mri_processing_protocol` (`ProcessProtocolID`),
  CONSTRAINT `FK_files_FileTypes` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`),
  CONSTRAINT `FK_files_HrrtArchiveID` FOREIGN KEY (`HrrtArchiveID`) REFERENCES `hrrt_archive` (`HrrtArchiveID`),
  CONSTRAINT `FK_files_TarchiveID` FOREIGN KEY (`TarchiveSource`) REFERENCES `tarchive` (`TarchiveID`),
  CONSTRAINT `FK_files_scannerID` FOREIGN KEY (`ScannerID`) REFERENCES `mri_scanner` (`ID`),
  CONSTRAINT `files_bids_info_id_fk` FOREIGN KEY (`BidsInfoID`) REFERENCES `bids_file` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `files_auto_ingestion_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `files_auto_ingestion_list` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `OriginalPath` varchar(255) NOT NULL,
  `FileName` varchar(255) NOT NULL,
  `FileDestination` varchar(255) NOT NULL,
  `FileID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_files_auto_ingestion_list_1` (`FileID`),
  KEY `FK_files_auto_ingestion_list_2` (`ProjectID`),
  CONSTRAINT `FK_files_auto_ingestion_list_1` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_files_auto_ingestion_list_2` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `files_intermediary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `files_intermediary` (
  `IntermedID` int(11) NOT NULL AUTO_INCREMENT,
  `Output_FileID` int(10) unsigned NOT NULL,
  `Input_FileID` int(10) unsigned NOT NULL,
  `Tool` varchar(255) NOT NULL,
  PRIMARY KEY (`IntermedID`),
  KEY `FK_files_intermediary_1` (`Output_FileID`),
  KEY `FK_files_intermediary_2` (`Input_FileID`),
  CONSTRAINT `FK_files_intermediary_1` FOREIGN KEY (`Output_FileID`) REFERENCES `files` (`FileID`),
  CONSTRAINT `FK_files_intermediary_2` FOREIGN KEY (`Input_FileID`) REFERENCES `files` (`FileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `files_qcstatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `files_qcstatus` (
  `FileQCID` int(11) NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned DEFAULT NULL,
  `SeriesUID` varchar(64) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `QCStatus` enum('Pass','Fail') DEFAULT NULL,
  `QCFirstChangeTime` int(10) unsigned DEFAULT NULL,
  `QCLastChangeTime` int(10) unsigned DEFAULT NULL,
  `Selected` enum('true','false') DEFAULT NULL,
  `PhaseEncodingDirection` varchar(5) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`FileQCID`),
  UNIQUE KEY `FileID` (`FileID`),
  KEY `FileID_2` (`FileID`),
  CONSTRAINT `FK_filesqcstatus_FileID` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `flag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flag` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned NOT NULL DEFAULT 0,
  `Test_name` varchar(255) NOT NULL DEFAULT '',
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `Data_entry` enum('In Progress','Complete') DEFAULT NULL,
  `Administration` enum('None','Partial','All') DEFAULT NULL,
  `Validity` enum('Questionable','Invalid','Valid') DEFAULT NULL,
  `Exclusion` enum('Fail','Pass') DEFAULT NULL,
  `UserID` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Data` text DEFAULT NULL,
  `Required_elements_completed` enum('Y','N') NOT NULL DEFAULT 'N',
  PRIMARY KEY (`CommentID`),
  KEY `flag_ID` (`ID`),
  KEY `flag_SessionID` (`SessionID`),
  KEY `flag_Test_name` (`Test_name`),
  KEY `flag_Exclusion` (`Exclusion`),
  KEY `flag_Data_entry` (`Data_entry`),
  KEY `flag_Validity` (`Validity`),
  KEY `flag_Administration` (`Administration`),
  KEY `flag_UserID` (`UserID`),
  CONSTRAINT `FK_flag_1` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_flag_2` FOREIGN KEY (`Test_name`) REFERENCES `test_names` (`Test_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `gene`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gene` (
  `GeneID` bigint(20) NOT NULL AUTO_INCREMENT,
  `Symbol` varchar(255) DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `NCBIID` varchar(255) DEFAULT NULL,
  `OfficialSymbol` varchar(255) DEFAULT NULL,
  `OfficialName` text DEFAULT NULL,
  `GenomeLocID` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`GeneID`),
  KEY `geneGenomeLocID` (`GenomeLocID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genome_loc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genome_loc` (
  `GenomeLocID` bigint(20) NOT NULL AUTO_INCREMENT,
  `Chromosome` varchar(255) DEFAULT NULL,
  `Strand` varchar(255) DEFAULT NULL,
  `EndLoc` int(11) DEFAULT NULL,
  `Size` int(11) DEFAULT NULL,
  `StartLoc` int(11) DEFAULT NULL,
  PRIMARY KEY (`GenomeLocID`),
  UNIQUE KEY `Chromosome` (`Chromosome`,`StartLoc`,`EndLoc`),
  KEY `Chromosome_2` (`Chromosome`,`EndLoc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomics_catalogue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomics_catalogue` (
  `GenomicsCatalogueID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ASSOCIATED_PROJECT` varchar(100) DEFAULT NULL,
  `CandID` int(6) NOT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `SpecimenID` int(10) unsigned DEFAULT NULL,
  `CLINICAL_DIAGNOSIS_STATUS` enum('Not-affected','Affected','Unknown','Asymptomatic') DEFAULT NULL,
  `SEX` enum('Female','Male','Unknown') NOT NULL DEFAULT 'Unknown',
  `SELF_REPORTED_ETHNICITY` varchar(100) DEFAULT NULL,
  `PEDIGREE_ID` varchar(100) DEFAULT NULL,
  `SELF_REPORTED_FAMILY_MEMBER` varchar(100) DEFAULT NULL,
  `KNOWN_MUTATION_STATUS` enum('Mutation detected','Mutation not detected','Unknown') DEFAULT NULL,
  `KNOWN_MUTATION_IDENTIFICATION` varchar(500) DEFAULT NULL,
  `FATHER` varchar(100) DEFAULT NULL,
  `MOTHER` varchar(100) DEFAULT NULL,
  `SAMPLE_ID` varchar(100) NOT NULL,
  `SAMPLE_ALIAS` varchar(100) DEFAULT NULL,
  `SEQUENCING_METHOD` varchar(20) NOT NULL,
  `BATCH` varchar(100) DEFAULT NULL,
  `MACHINE_PAIRING` varchar(100) DEFAULT NULL,
  `SEQUENCING_CENTER` varchar(100) DEFAULT NULL,
  `SEQUENCING_DATE` date DEFAULT NULL,
  `LIBRARY_TYPE` varchar(100) DEFAULT NULL,
  `SEQUENCING_RUN` varchar(100) DEFAULT NULL,
  `BIOINFORMATICS_WORKFLOW` varchar(100) DEFAULT NULL,
  `ANALYSIS_DATE` date DEFAULT NULL,
  `ADDITIONAL_INFORMATION` varchar(300) DEFAULT NULL,
  `DATA_AVAILABLE_NBC` enum('yes','no') NOT NULL,
  `DATA_AVAILABLE_CLOUD` enum('yes','no') NOT NULL,
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`GenomicsCatalogueID`),
  UNIQUE KEY `CandID` (`CandID`,`SAMPLE_ID`,`SEQUENCING_METHOD`,`BATCH`,`LIBRARY_TYPE`),
  KEY `FK_genomics_catalogue_2` (`LIBRARY_TYPE`),
  KEY `FK_genomics_catalogue_3` (`SEQUENCING_METHOD`),
  KEY `FK_genomics_catalogue_4` (`SpecimenID`),
  KEY `SessionID` (`SessionID`),
  CONSTRAINT `FK_genomics_catalogue_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_genomics_catalogue_2` FOREIGN KEY (`LIBRARY_TYPE`) REFERENCES `genomics_catalogue_library_types` (`Name`),
  CONSTRAINT `FK_genomics_catalogue_3` FOREIGN KEY (`SEQUENCING_METHOD`) REFERENCES `genomics_catalogue_sequencing_methods` (`Name`),
  CONSTRAINT `FK_genomics_catalogue_4` FOREIGN KEY (`SpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomics_catalogue_diagnosis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomics_catalogue_diagnosis` (
  `GenomicsCatalogueID` int(10) unsigned NOT NULL,
  `Diagnosis` varchar(100) NOT NULL,
  PRIMARY KEY (`GenomicsCatalogueID`,`Diagnosis`),
  CONSTRAINT `FK_genomics_catalogue_diagnosis_1` FOREIGN KEY (`GenomicsCatalogueID`) REFERENCES `genomics_catalogue` (`GenomicsCatalogueID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomics_catalogue_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomics_catalogue_files` (
  `GenomicsCatalogueID` int(10) unsigned NOT NULL,
  `Location` enum('Beluga','Cloud','Rorqual') NOT NULL,
  `Type` enum('Raw','Analyzed') NOT NULL,
  `Path` varchar(500) NOT NULL,
  PRIMARY KEY (`GenomicsCatalogueID`,`Location`,`Type`,`Path`),
  CONSTRAINT `FK_genomics_catalogue_files_1` FOREIGN KEY (`GenomicsCatalogueID`) REFERENCES `genomics_catalogue` (`GenomicsCatalogueID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomics_catalogue_library_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomics_catalogue_library_types` (
  `LibraryTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`LibraryTypeID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomics_catalogue_sequencing_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomics_catalogue_sequencing_methods` (
  `SequencingMethodID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`SequencingMethodID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_analysis_modality_enum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_analysis_modality_enum` (
  `analysis_modality` varchar(100) NOT NULL,
  PRIMARY KEY (`analysis_modality`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_candidate_files_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_candidate_files_rel` (
  `CandID` int(6) NOT NULL,
  `GenomicFileID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`CandID`,`GenomicFileID`),
  KEY `GenomicFileID` (`GenomicFileID`),
  CONSTRAINT `genomic_candidate_files_rel_ibfk_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `genomic_candidate_files_rel_ibfk_2` FOREIGN KEY (`GenomicFileID`) REFERENCES `genomic_files` (`GenomicFileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_cpg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_cpg` (
  `sample_label` varchar(100) NOT NULL,
  `cpg_name` varchar(100) NOT NULL,
  `beta_value` decimal(4,3) DEFAULT NULL,
  PRIMARY KEY (`sample_label`,`cpg_name`),
  KEY `cpg_name` (`cpg_name`),
  CONSTRAINT `genomic_cpg_ibfk_1` FOREIGN KEY (`sample_label`) REFERENCES `genomic_sample_candidate_rel` (`sample_label`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `genomic_cpg_ibfk_2` FOREIGN KEY (`cpg_name`) REFERENCES `genomic_cpg_annotation` (`cpg_name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_cpg_annotation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_cpg_annotation` (
  `cpg_name` varchar(100) NOT NULL,
  `address_id_a` int(10) unsigned DEFAULT NULL,
  `probe_seq_a` varchar(100) DEFAULT NULL,
  `address_id_b` int(10) unsigned DEFAULT NULL,
  `probe_seq_b` varchar(100) DEFAULT NULL,
  `design_type` varchar(20) DEFAULT NULL,
  `color_channel` enum('Red','Grn') DEFAULT NULL,
  `genome_build` varchar(40) DEFAULT NULL,
  `probe_snp_10` varchar(40) DEFAULT NULL,
  `gene_name` text DEFAULT NULL,
  `gene_acc_num` text DEFAULT NULL,
  `gene_group` text DEFAULT NULL,
  `island_loc` varchar(100) DEFAULT NULL,
  `island_relation` enum('island','n_shelf','n_shore','s_shelf','s_shore') DEFAULT NULL,
  `fantom_promoter_loc` varchar(100) DEFAULT NULL,
  `dmr` enum('CDMR','DMR','RDMR') DEFAULT NULL,
  `enhancer` tinyint(1) DEFAULT NULL,
  `hmm_island_loc` varchar(100) DEFAULT NULL,
  `reg_feature_loc` varchar(100) DEFAULT NULL,
  `reg_feature_group` varchar(100) DEFAULT NULL,
  `dhs` tinyint(1) DEFAULT NULL,
  `platform_id` bigint(20) DEFAULT NULL,
  `Chromosome` varchar(255) DEFAULT NULL,
  `Strand` varchar(255) DEFAULT NULL,
  `EndLoc` int(11) DEFAULT NULL,
  `StartLoc` int(11) DEFAULT NULL,
  PRIMARY KEY (`cpg_name`),
  KEY `platform_id` (`platform_id`),
  KEY `index3` (`Chromosome`,`StartLoc`,`EndLoc`,`Strand`),
  CONSTRAINT `genomic_cpg_annotation_ibfk_2` FOREIGN KEY (`platform_id`) REFERENCES `genotyping_platform` (`PlatformID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_files` (
  `GenomicFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileName` varchar(255) NOT NULL,
  `FilePackage` tinyint(1) DEFAULT NULL,
  `Description` varchar(255) NOT NULL,
  `FileType` varchar(255) NOT NULL,
  `FileSize` int(20) NOT NULL,
  `Platform` varchar(255) DEFAULT NULL,
  `Batch` varchar(255) DEFAULT NULL,
  `Source` varchar(255) DEFAULT NULL,
  `Date_taken` date DEFAULT NULL,
  `Category` enum('raw','cleaned') DEFAULT NULL,
  `Pipeline` varchar(255) DEFAULT NULL,
  `Algorithm` varchar(255) DEFAULT NULL,
  `Normalization` varchar(255) DEFAULT NULL,
  `SampleID` varchar(255) DEFAULT NULL,
  `AnalysisProtocol` varchar(255) DEFAULT NULL,
  `InsertedByUserID` varchar(255) NOT NULL DEFAULT '',
  `Date_inserted` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Caveat` tinyint(1) DEFAULT NULL,
  `Notes` text DEFAULT NULL,
  `AnalysisModality` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`GenomicFileID`),
  KEY `AnalysisModality` (`AnalysisModality`),
  CONSTRAINT `genomic_files_ibfk_1` FOREIGN KEY (`AnalysisModality`) REFERENCES `genomic_analysis_modality_enum` (`analysis_modality`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genomic_sample_candidate_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genomic_sample_candidate_rel` (
  `sample_label` varchar(100) NOT NULL,
  `CandID` int(6) NOT NULL,
  PRIMARY KEY (`sample_label`,`CandID`),
  UNIQUE KEY `sample_label` (`sample_label`),
  KEY `CandID` (`CandID`),
  CONSTRAINT `genomic_sample_candidate_rel_ibfk_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `genotyping_platform`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genotyping_platform` (
  `PlatformID` bigint(20) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `TechnologyType` varchar(255) DEFAULT NULL,
  `Provider` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PlatformID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `GWAS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GWAS` (
  `GWASID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SNPID` bigint(20) NOT NULL,
  `rsID` varchar(20) DEFAULT NULL,
  `MajorAllele` enum('A','C','T','G') DEFAULT NULL,
  `MinorAllele` enum('A','C','T','G') DEFAULT NULL,
  `MAF` varchar(20) DEFAULT NULL,
  `Estimate` varchar(20) DEFAULT NULL,
  `StdErr` varchar(20) DEFAULT NULL,
  `Pvalue` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`GWASID`),
  KEY `SNPID` (`SNPID`),
  CONSTRAINT `GWAS_ibfk_1` FOREIGN KEY (`SNPID`) REFERENCES `SNP` (`SNPID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Stores results of Genome-Wide Analysis Study';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hed_schema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hed_schema` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Version` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL,
  `URL` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `URL` (`URL`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hed_schema_nodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hed_schema_nodes` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ParentID` int(10) unsigned DEFAULT NULL,
  `SchemaID` int(10) unsigned NOT NULL,
  `Name` varchar(255) NOT NULL,
  `LongName` varchar(255) NOT NULL,
  `Description` text NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_hed_parent_node` (`ParentID`),
  KEY `FK_hed_schema` (`SchemaID`),
  CONSTRAINT `FK_hed_parent_node` FOREIGN KEY (`ParentID`) REFERENCES `hed_schema_nodes` (`ID`),
  CONSTRAINT `FK_hed_schema` FOREIGN KEY (`SchemaID`) REFERENCES `hed_schema` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hed_tag_endorsement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hed_tag_endorsement` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `HEDRelID` int(10) unsigned NOT NULL,
  `HEDTable` enum('physiological_task_event_hed_rel','bids_event_dataset_mapping','bids_event_file_mapping') NOT NULL,
  `EndorsedBy` int(10) unsigned NOT NULL,
  `EndorsementStatus` enum('Endorsed','Caveat','Comment') NOT NULL,
  `EndorsementComment` text DEFAULT NULL,
  `EndorsedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_endorsed_by_user` (`EndorsedBy`),
  CONSTRAINT `FK_endorsed_by_user` FOREIGN KEY (`EndorsedBy`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hed_tag_endorsement_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hed_tag_endorsement_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `EndorsementID` int(10) unsigned NOT NULL,
  `Action` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `HEDRelID` int(10) unsigned NOT NULL,
  `HEDTable` enum('physiological_task_event_hed_rel','bids_event_dataset_mapping','bids_event_file_mapping') NOT NULL,
  `EndorsedBy` int(10) unsigned NOT NULL,
  `EndorsementStatus` enum('Endorsed','Caveat','Comment') NOT NULL,
  `EndorsementComment` text DEFAULT NULL,
  `EndorsedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_endorsement_id` (`EndorsementID`),
  KEY `FK_endorsed_by_user_history` (`EndorsedBy`),
  CONSTRAINT `FK_endorsed_by_user_history` FOREIGN KEY (`EndorsedBy`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_endorsement_id` FOREIGN KEY (`EndorsementID`) REFERENCES `hed_tag_endorsement` (`ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hed_tag_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hed_tag_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `HEDTableID` int(10) unsigned NOT NULL,
  `HEDTable` enum('physiological_task_event_hed_rel','bids_event_dataset_mapping','bids_event_file_mapping') NOT NULL,
  `HEDReferenceID` int(10) unsigned NOT NULL,
  `TaggedBy` int(10) unsigned DEFAULT NULL,
  `PropertyName` varchar(50) DEFAULT NULL,
  `PropertyValue` varchar(255) DEFAULT NULL,
  `HEDTagID` int(10) unsigned DEFAULT NULL,
  `TagValue` text DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `HasPairing` tinyint(1) DEFAULT 0,
  `PairRelID` int(10) unsigned DEFAULT NULL,
  `AdditionalMembers` int(10) unsigned DEFAULT 0,
  `ModificationType` enum('insert','update','delete') NOT NULL,
  `ModifiedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_hed_tagged_by_history` (`TaggedBy`),
  CONSTRAINT `FK_hed_tagged_by_history` FOREIGN KEY (`TaggedBy`) REFERENCES `users` (`ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `help`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help` (
  `helpID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hash` varchar(32) DEFAULT NULL,
  `topic` varchar(100) NOT NULL DEFAULT '',
  `content` text NOT NULL,
  `created` datetime DEFAULT NULL,
  `updated` datetime DEFAULT NULL,
  PRIMARY KEY (`helpID`),
  UNIQUE KEY `hash` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tbl` varchar(255) NOT NULL DEFAULT '',
  `col` varchar(255) NOT NULL DEFAULT '',
  `old` longtext DEFAULT NULL,
  `new` longtext DEFAULT NULL,
  `primaryCols` text DEFAULT NULL,
  `primaryVals` text DEFAULT NULL,
  `changeDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `userID` varchar(255) NOT NULL DEFAULT '',
  `type` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='This table keeps track of ongoing changes in the database. ';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hrrt_archive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hrrt_archive` (
  `HrrtArchiveID` int(11) NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `EcatFileCount` int(11) NOT NULL DEFAULT 0,
  `NonEcatFileCount` int(11) NOT NULL DEFAULT 0,
  `DateAcquired` date DEFAULT NULL,
  `DateArchived` datetime DEFAULT NULL,
  `PatientName` varchar(50) NOT NULL DEFAULT '',
  `CenterName` varchar(50) NOT NULL DEFAULT '',
  `CreatingUser` varchar(50) NOT NULL DEFAULT '',
  `Blake2bArchive` varchar(255) DEFAULT NULL,
  `ArchiveLocation` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`HrrtArchiveID`),
  KEY `patNam` (`CenterName`(10),`PatientName`(30)),
  KEY `FK_hrrt_archive_sessionID` (`SessionID`),
  CONSTRAINT `FK_hrrt_archive_sessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hrrt_archive_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hrrt_archive_files` (
  `HrrtArchiveFileID` int(11) NOT NULL AUTO_INCREMENT,
  `HrrtArchiveID` int(11) NOT NULL DEFAULT 0,
  `Blake2bHash` varchar(255) NOT NULL,
  `FileName` varchar(255) NOT NULL,
  PRIMARY KEY (`HrrtArchiveFileID`),
  KEY `HrrtArchiveID` (`HrrtArchiveID`),
  CONSTRAINT `hrrt_archive_files_ibfk_1` FOREIGN KEY (`HrrtArchiveID`) REFERENCES `hrrt_archive` (`HrrtArchiveID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ImagingFileTypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ImagingFileTypes` (
  `type` varchar(12) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `import_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_log` (
  `ImportLogID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ImportDate` datetime DEFAULT current_timestamp(),
  `dumpDate` datetime DEFAULT NULL,
  `UserID` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ImportLogID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `import_log_query`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_log_query` (
  `ImportLogID` int(10) unsigned DEFAULT NULL,
  `Comparaison` enum('equal','not equal','like','not like') DEFAULT NULL,
  `Parameter` varchar(25) NOT NULL,
  `Value` varchar(255) NOT NULL,
  UNIQUE KEY `logQueryParam` (`ImportLogID`,`Parameter`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `import_log_row`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_log_row` (
  `ImportLogID` int(10) unsigned DEFAULT NULL,
  `ProjectID` int(4) DEFAULT NULL,
  `ProtocolID` int(10) DEFAULT NULL,
  `DiagnosisID` int(4) DEFAULT NULL,
  `SessionID` int(10) DEFAULT NULL,
  `CandID` int(6) DEFAULT NULL,
  `TMDonorNumber` char(6) DEFAULT NULL,
  `TMSampleNumber` char(12) DEFAULT NULL,
  `FTCycle` int(2) unsigned DEFAULT NULL,
  `PrepDate` date DEFAULT NULL,
  `EventDate` date DEFAULT NULL,
  `DateOfBirth` date DEFAULT NULL,
  `CollectionDate` date DEFAULT NULL,
  `SiteCode` varchar(50) DEFAULT NULL,
  `SampleCategory` varchar(50) DEFAULT NULL,
  `ProgStatus` varchar(50) DEFAULT NULL,
  `SampleType` varchar(50) DEFAULT NULL,
  `DiseaseCode` varchar(50) DEFAULT NULL,
  `PrepBy` varchar(20) DEFAULT NULL,
  `StorageStatus` varchar(20) DEFAULT NULL,
  `CollectedBy` varchar(20) DEFAULT NULL,
  `QtyUnits` varchar(20) DEFAULT NULL,
  `SiteOfTissue` varchar(50) DEFAULT NULL,
  `StorageAddress` varchar(25) DEFAULT NULL,
  `QtyOnHand` varchar(20) DEFAULT NULL,
  `Comments` varchar(255) DEFAULT NULL,
  `Sex` varchar(10) DEFAULT NULL,
  `File1` varchar(50) DEFAULT NULL,
  `Eventname` varchar(20) DEFAULT NULL,
  `BankName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `instrument_data_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrument_data_files` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FilePath` varchar(255) NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `instrument_data_files_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrument_data_files_backup` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `FlagID` int(10) unsigned DEFAULT NULL,
  `FilePath` varchar(255) NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  KEY `fk_instrument_data_files_backup_flag` (`FlagID`),
  CONSTRAINT `fk_instrument_data_files_backup_flag` FOREIGN KEY (`FlagID`) REFERENCES `flag` (`ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `instrument_data_files_flag_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrument_data_files_flag_rel` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned NOT NULL,
  `FlagID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `idx_file` (`FileID`),
  KEY `idx_flag` (`FlagID`),
  CONSTRAINT `fk_rel_file` FOREIGN KEY (`FileID`) REFERENCES `instrument_data_files` (`ID`) ON DELETE CASCADE,
  CONSTRAINT `fk_rel_flag` FOREIGN KEY (`FlagID`) REFERENCES `flag` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `instrument_subtests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrument_subtests` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Test_name` varchar(255) NOT NULL DEFAULT '',
  `Subtest_name` varchar(255) NOT NULL DEFAULT '',
  `Description` varchar(255) NOT NULL DEFAULT '',
  `Order_number` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `unique_index` (`Test_name`,`Subtest_name`),
  KEY `FK_instrument_subtests_1` (`Test_name`),
  CONSTRAINT `FK_instrument_subtests_1` FOREIGN KEY (`Test_name`) REFERENCES `test_names` (`Test_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ipsc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipsc` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `OriginSpecimenID` int(10) unsigned DEFAULT NULL,
  `ParentCellLineID` int(10) unsigned DEFAULT NULL,
  `SessionID` int(10) unsigned NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Code` varchar(10) NOT NULL,
  `ShippingStatus` enum('Ready to Ship','Available Upon Request','Not Available') NOT NULL,
  `SexChromosomes` enum('XX','XY','XXY','XXX') NOT NULL,
  `Reprogramming` enum('Sendai Virus','Episomal') NOT NULL,
  `HealthStatus` enum('Healthy','Disease') NOT NULL,
  `DiseaseGene` varchar(100) DEFAULT NULL,
  `DiseaseMutation` varchar(100) DEFAULT NULL,
  `GeneticEditing` enum('yes','no') NOT NULL,
  `EditingType` enum('CRISPR-Cas9 KO','CRISPR-Cas9 KI','CRISPR-Cas9 KO+KI') DEFAULT NULL,
  `GeneEdited` varchar(50) DEFAULT NULL,
  `EnsemblID` varchar(50) DEFAULT NULL,
  `IsogenicControl` enum('yes','no') NOT NULL,
  `QCStatus` enum('pass','fail') NOT NULL,
  `QCComments` text DEFAULT NULL,
  `PassageNumber` varchar(10) NOT NULL,
  `Datasheet` varchar(100) DEFAULT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`),
  KEY `FK_ipsc_OriginSpecimenID` (`OriginSpecimenID`),
  KEY `FK_ipsc_ParentCellLineID` (`ParentCellLineID`),
  KEY `FK_ipsc_SessionID` (`SessionID`),
  KEY `FK_ipsc_CenterID` (`CenterID`),
  KEY `FK_ipsc_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_ipsc_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_ipsc_OriginSpecimenID` FOREIGN KEY (`OriginSpecimenID`) REFERENCES `biobank_specimen` (`SpecimenID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ipsc_ParentCellLineID` FOREIGN KEY (`ParentCellLineID`) REFERENCES `ipsc` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ipsc_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_ipsc_SessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues` (
  `issueID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '',
  `reporter` varchar(255) NOT NULL DEFAULT '',
  `assignee` varchar(255) DEFAULT NULL,
  `status` enum('new','acknowledged','feedback','assigned','resolved','closed') NOT NULL DEFAULT 'new',
  `priority` enum('low','normal','high','urgent','immediate') NOT NULL DEFAULT 'low',
  `module` int(10) unsigned DEFAULT NULL,
  `dateCreated` datetime DEFAULT NULL,
  `lastUpdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `lastUpdatedBy` varchar(255) DEFAULT NULL,
  `sessionID` int(10) unsigned DEFAULT NULL,
  `centerID` int(10) unsigned DEFAULT NULL,
  `candID` int(6) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`issueID`),
  KEY `fk_issues_1` (`reporter`),
  KEY `fk_issues_2` (`assignee`),
  KEY `fk_issues_3` (`candID`),
  KEY `fk_issues_4` (`sessionID`),
  KEY `fk_issues_5` (`centerID`),
  KEY `fk_issues_6` (`lastUpdatedBy`),
  KEY `fk_issues_8` (`category`),
  KEY `module` (`module`),
  CONSTRAINT `fk_issues_1` FOREIGN KEY (`reporter`) REFERENCES `users` (`UserID`),
  CONSTRAINT `fk_issues_2` FOREIGN KEY (`assignee`) REFERENCES `users` (`UserID`),
  CONSTRAINT `fk_issues_3` FOREIGN KEY (`candID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `fk_issues_4` FOREIGN KEY (`sessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `fk_issues_5` FOREIGN KEY (`centerID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `fk_issues_6` FOREIGN KEY (`lastUpdatedBy`) REFERENCES `users` (`UserID`),
  CONSTRAINT `fk_issues_8` FOREIGN KEY (`category`) REFERENCES `issues_categories` (`categoryName`),
  CONSTRAINT `issues_ibfk_1` FOREIGN KEY (`module`) REFERENCES `modules` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_attachments` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `issueID` int(11) unsigned NOT NULL,
  `file_hash` varchar(64) NOT NULL,
  `date_added` timestamp NOT NULL DEFAULT current_timestamp(),
  `file_name` varchar(255) NOT NULL DEFAULT '',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `user` varchar(255) NOT NULL DEFAULT '',
  `description` text DEFAULT NULL,
  `file_size` int(20) DEFAULT NULL,
  `mime_type` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `fk_issues_attachments_issue` (`issueID`),
  CONSTRAINT `fk_issues_attachments_issue` FOREIGN KEY (`issueID`) REFERENCES `issues` (`issueID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_categories` (
  `categoryID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `categoryName` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`categoryID`),
  UNIQUE KEY `categoryName` (`categoryName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_comments` (
  `issueCommentID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `issueID` int(11) unsigned NOT NULL,
  `dateAdded` timestamp NOT NULL DEFAULT current_timestamp(),
  `addedBy` varchar(255) NOT NULL DEFAULT '',
  `issueComment` text NOT NULL,
  PRIMARY KEY (`issueCommentID`),
  KEY `fk_issue_comments_1` (`issueID`),
  CONSTRAINT `fk_issue_comments_1` FOREIGN KEY (`issueID`) REFERENCES `issues` (`issueID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_comments_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_comments_history` (
  `issueCommentHistoryID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `issueCommentID` int(11) unsigned NOT NULL,
  `dateEdited` timestamp NOT NULL DEFAULT current_timestamp(),
  `newValue` longtext NOT NULL,
  `editedBy` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`issueCommentHistoryID`),
  KEY `fk_issues_comments_history` (`issueCommentID`),
  CONSTRAINT `fk_issues_comments_history` FOREIGN KEY (`issueCommentID`) REFERENCES `issues_comments` (`issueCommentID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_history` (
  `issueHistoryID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `newValue` longtext NOT NULL,
  `dateAdded` timestamp NOT NULL DEFAULT current_timestamp(),
  `fieldChanged` enum('assignee','status','comment','sessionID','centerID','title','category','module','lastUpdatedBy','priority','candID','watching') NOT NULL DEFAULT 'comment',
  `issueID` int(11) unsigned NOT NULL,
  `addedBy` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`issueHistoryID`),
  KEY `fk_issues_comments_1` (`issueID`),
  CONSTRAINT `fk_issues_comments_1` FOREIGN KEY (`issueID`) REFERENCES `issues` (`issueID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `issues_watching`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues_watching` (
  `userID` varchar(255) NOT NULL DEFAULT '',
  `issueID` int(11) unsigned NOT NULL,
  PRIMARY KEY (`userID`,`issueID`),
  KEY `fk_issues_watching_2` (`issueID`),
  CONSTRAINT `fk_issues_watching_1` FOREIGN KEY (`userID`) REFERENCES `users` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_clinical_data_als`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_clinical_data_als` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `diagnosis` enum('pls','hsp','als_ftd') DEFAULT NULL,
  `clinical_diagnosis` varchar(255) DEFAULT NULL,
  `date_of_diagnosis` date DEFAULT NULL,
  `date_symptom_onset` date DEFAULT NULL,
  `date_symptom_onset_month_year` date DEFAULT NULL,
  `site_of_onset` varchar(255) DEFAULT NULL,
  `date_of_prevention` date DEFAULT NULL,
  `date_of_fulgent` date DEFAULT NULL,
  `genetics_results` enum('resulted','pending','n_a','refused','not_done') DEFAULT NULL,
  `genetics_report_file` varchar(255) DEFAULT NULL,
  `gene_C9orf72` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FUS` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SOD1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TARDBP` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ABCD1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ABHD12` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ALS2` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANG` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANXA11` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ARHGEF28` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ATXN1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ATXN2` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CDH13` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHCHD10` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHGB` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHMP2B` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CRYM` enum('negative','positive','vus') DEFAULT NULL,
  `gene_DAO` enum('negative','positive','vus') DEFAULT NULL,
  `gene_DCTN1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ERBB4` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FIG4` enum('negative','positive','vus') DEFAULT NULL,
  `gene_GRN` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA2B1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_KIF5A` enum('negative','positive','vus') DEFAULT NULL,
  `gene_LUM` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MAPT` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MATR3` enum('negative','positive','vus') DEFAULT NULL,
  `gene_NEFH` enum('negative','positive','vus') DEFAULT NULL,
  `gene_NEK1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_OPTN` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PARK7` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PFN1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PRPH` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN2` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SETX` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SIGMAR1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPART` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPG11` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPG20` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SQSTM1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TAF15` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TBK1` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TREM2` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TRPM7` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TUBA4A` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UBQLN2` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UNC13A` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VAPB` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VCP` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VEGFA` enum('negative','positive','vus') DEFAULT NULL,
  `genetics_comments` text DEFAULT NULL,
  `dementia` enum('absent','ftd','alzheimers','other') DEFAULT NULL,
  `dementia_other` varchar(255) DEFAULT NULL,
  `family_als_other_mnd` enum('present','absent') DEFAULT NULL,
  `family_alzheimers` enum('present','absent') DEFAULT NULL,
  `family_ftd` enum('present','absent') DEFAULT NULL,
  `family_other_dementia` enum('present','absent') DEFAULT NULL,
  `family_other_dementia_specify` varchar(255) DEFAULT NULL,
  `family_other_neurodegenerative_disease` enum('present','absent') DEFAULT NULL,
  `family_other_neurodegenerative_disease_specify` varchar(255) DEFAULT NULL,
  `family_comments` text DEFAULT NULL,
  `current_als_sites_examination_date` date DEFAULT NULL,
  `current_bulbar_umn` enum('yes','no','not_done') DEFAULT NULL,
  `current_bulbar_lmn` enum('yes','no','not_done') DEFAULT NULL,
  `current_cervical_umn` enum('yes','no','not_done') DEFAULT NULL,
  `current_cervical_lmn` enum('yes','no','not_done') DEFAULT NULL,
  `current_thoracic_umn` enum('yes','no','not_done') DEFAULT NULL,
  `current_thoracic_lmn` enum('yes','no','not_done') DEFAULT NULL,
  `current_lumbar_umn` enum('yes','no','not_done') DEFAULT NULL,
  `current_lumbar_lmn` enum('yes','no','not_done') DEFAULT NULL,
  `emg_not_available` varchar(255) DEFAULT NULL,
  `emg_date` date DEFAULT NULL,
  `bulbar_emg_lmn` enum('fasciculations','fibrillations','psw','no') DEFAULT NULL,
  `cervical_emg_lmn` enum('fasciculations','fibrillations','psw','no') DEFAULT NULL,
  `thoracic_emg_lmn` enum('fasciculations','fibrillations','psw','no') DEFAULT NULL,
  `lumbar_emg_lmn` enum('fasciculations','fibrillations','psw','no') DEFAULT NULL,
  `cmap_lmn` enum('normal','abnormal') DEFAULT NULL,
  `emg_comments` text DEFAULT NULL,
  `el_escorial_not_done` varchar(255) DEFAULT NULL,
  `el_escorial` enum('possible','probable','probable_laboratory_supported','definite') DEFAULT NULL,
  `ashworth_not_done` varchar(255) DEFAULT NULL,
  `ashworth_spasticity_right_arm` enum('0','1','2','3','4') DEFAULT NULL,
  `ashworth_spasticity_left_arm` enum('0','1','2','3','4') DEFAULT NULL,
  `ashworth_spasticity_right_leg` enum('0','1','2','3','4') DEFAULT NULL,
  `ashworth_spasticity_left_leg` enum('0','1','2','3','4') DEFAULT NULL,
  `csf_collected` enum('yes','no') DEFAULT NULL,
  `csf_collection_date` date DEFAULT NULL,
  `gene_C9orf72_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FUS_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SOD1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TARDBP_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANG_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANXA11_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ARHGEF28_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CDH13_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHMP2B_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_GRN_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA2B1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_KIF5A_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MAPT_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_OPTN_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PFN1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN2_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SETX_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SQSTM1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TBK1_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TREM2_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UBQLN2_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VAPB_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VCP_prevention` enum('negative','positive','vus') DEFAULT NULL,
  `gene_C9orf72_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FUS_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SOD1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TARDBP_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ABCD1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ABHD12_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ALS2_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANG_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ARHGEF28_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHCHD10_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHMP2B_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CRYM_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_DAO_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_DCTN1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ERBB4_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FIG4_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_GRN_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA2B1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_LUM_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MAPT_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MATR3_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_NEFH_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_NEK1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_OPTN_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PFN1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SIGMAR1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPART_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPG11_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SQSTM1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TAF15_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TBK1_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TREM2_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TRPM7_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TUBA4A_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UBQLN2_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UNC13A_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VAPB_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VCP_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VEGFA_fulgent` enum('negative','positive','vus') DEFAULT NULL,
  `date_of_mng` date DEFAULT NULL,
  `gene_C9orf72_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FUS_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SOD1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_TARDBP_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ALS2_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ANG_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ATXN2_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHCHD10_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_CHMP2B_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_DCTN1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_ERBB4_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_FIG4_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_HNRNPA1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MAPT_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_MATR3_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_NEFH_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_OPTN_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PARK7_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PFN1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PRPH_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_PSEN1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SETX_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SIGMAR1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SPG11_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_SQSTM1_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_UBQLN2_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VAPB_mng` enum('negative','positive','vus') DEFAULT NULL,
  `gene_VCP_mng` enum('negative','positive','vus') DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_clinical_data_als_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_clinical_data_ms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_clinical_data_ms` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mstype` enum('notMs','rr','sp','pp') DEFAULT NULL,
  `poser` enum('definite','probable','possible') DEFAULT NULL,
  `mcdonald` enum('definite','probable','possible') DEFAULT NULL,
  `nmo` varchar(255) DEFAULT NULL,
  `date_symptom_onset` date DEFAULT NULL,
  `date_of_diagnosis` date DEFAULT NULL,
  `date_symptom_onset_month_year` date DEFAULT NULL,
  `avonex` varchar(255) DEFAULT NULL,
  `rebif` varchar(255) DEFAULT NULL,
  `copaxone` varchar(255) DEFAULT NULL,
  `tysabri` varchar(255) DEFAULT NULL,
  `gilenya` varchar(255) DEFAULT NULL,
  `mavenclad` varchar(255) DEFAULT NULL,
  `aubagio` varchar(255) DEFAULT NULL,
  `tectfidera` varchar(255) DEFAULT NULL,
  `ocrevus` varchar(255) DEFAULT NULL,
  `lemtrada` varchar(255) DEFAULT NULL,
  `other` varchar(255) DEFAULT NULL,
  `untreated` varchar(255) DEFAULT NULL,
  `medical_history` text DEFAULT NULL,
  `family_history` text DEFAULT NULL,
  `relapse_start_date` date DEFAULT NULL,
  `relapse_severity` enum('mild','moderate','severe') DEFAULT NULL,
  `relapse_location` enum('multifocal','optic_neuritis','hemispheric','brainstem','cord') DEFAULT NULL,
  `steroids` varchar(255) DEFAULT NULL,
  `sleep_disturbance` enum('sleep_disturbance_mild','sleep_disturbance_moderate','sleep_disturbance_severe') DEFAULT NULL,
  `energy` enum('energy_mild','energy_moderate','energy_severe') DEFAULT NULL,
  `morale_depression` enum('morale_depression_mild','morale_depression_moderate','morale_depression_severe') DEFAULT NULL,
  `morale_anxiety` enum('morale_anxiety_mild','morale_anxiety_moderate','morale_anxiety_severe') DEFAULT NULL,
  `cognition_memory` enum('cognition_memory_mild','cognition_memory_moderate','cognition_memory_severe') DEFAULT NULL,
  `cognition_concentration` enum('cognition_concentration_mild','cognition_concentration_moderate','cognition_concentration_severe') DEFAULT NULL,
  `bowel` enum('bowel_mild','bowel_moderate','bowel_severe') DEFAULT NULL,
  `bladder` enum('bladder_mild','bladder_moderate','bladder_severe') DEFAULT NULL,
  `pain` enum('pain_mild','pain_moderate','pain_severe') DEFAULT NULL,
  `ralapse_other` enum('pain_mild','pain_moderate','pain_severe') DEFAULT NULL,
  `condition_stable` varchar(255) DEFAULT NULL,
  `new_symptoms` varchar(255) DEFAULT NULL,
  `compliance` varchar(255) DEFAULT NULL,
  `relapse_comments` text DEFAULT NULL,
  `edss_date` date DEFAULT NULL,
  `edssScore` varchar(255) DEFAULT NULL,
  `ambulationDistance` varchar(255) DEFAULT NULL,
  `ambulationDistance_select` enum('ambulationDistance_500','ambulationDistance_5') DEFAULT NULL,
  `ambulation` enum('withoutAids','unilateralSupport','bilateralSupport') DEFAULT NULL,
  `t25f_Walk` text DEFAULT NULL,
  `treatment_medication` enum('treatmentMed_noMed','treatmentMed_sameRx','treatmentMed_Renewal') DEFAULT NULL,
  `treatment_change` enum('treatmentChange_12month','treatmentChange_other','treatmentChange_over30min') DEFAULT NULL,
  `treatment_add` text DEFAULT NULL,
  `general_comments` text DEFAULT NULL,
  `avonex_dose` text DEFAULT NULL,
  `avonex_start` date DEFAULT NULL,
  `avonex_stop` date DEFAULT NULL,
  `rebif_dose` text DEFAULT NULL,
  `rebif_start` date DEFAULT NULL,
  `rebif_stop` date DEFAULT NULL,
  `copaxone_dose` text DEFAULT NULL,
  `copaxone_start` date DEFAULT NULL,
  `copaxone_stop` date DEFAULT NULL,
  `tysabri_dose` text DEFAULT NULL,
  `tysabri_start` date DEFAULT NULL,
  `tysabri_stop` date DEFAULT NULL,
  `gilenya_dose` text DEFAULT NULL,
  `gilenya_start` date DEFAULT NULL,
  `gilenya_stop` date DEFAULT NULL,
  `mavenclad_dose` text DEFAULT NULL,
  `mavenclad_start` date DEFAULT NULL,
  `mavenclad_stop` date DEFAULT NULL,
  `aubagio_dose` text DEFAULT NULL,
  `aubagio_start` date DEFAULT NULL,
  `aubagio_stop` date DEFAULT NULL,
  `tectfidera_dose` text DEFAULT NULL,
  `tectfidera_start` date DEFAULT NULL,
  `tectfidera_stop` date DEFAULT NULL,
  `ocrevus_dose` text DEFAULT NULL,
  `ocrevus_start` date DEFAULT NULL,
  `ocrevus_stop` date DEFAULT NULL,
  `lemtrada_dose` text DEFAULT NULL,
  `lemtrada_start` date DEFAULT NULL,
  `lemtrada_stop` date DEFAULT NULL,
  `other_specify` text DEFAULT NULL,
  `other_dose` text DEFAULT NULL,
  `other_start` date DEFAULT NULL,
  `other_stop` date DEFAULT NULL,
  `medication1` text DEFAULT NULL,
  `medication_start_date1` date DEFAULT NULL,
  `medication_stop_date1` date DEFAULT NULL,
  `medication2` text DEFAULT NULL,
  `medication_start_date2` date DEFAULT NULL,
  `medication_stop_date2` date DEFAULT NULL,
  `medication3` text DEFAULT NULL,
  `medication_start_date3` date DEFAULT NULL,
  `medication_stop_date3` date DEFAULT NULL,
  `medication4` text DEFAULT NULL,
  `medication_start_date4` date DEFAULT NULL,
  `medication_stop_date4` date DEFAULT NULL,
  `medication5` text DEFAULT NULL,
  `medication_start_date5` date DEFAULT NULL,
  `medication_stop_date5` date DEFAULT NULL,
  `medication_start_date6` date DEFAULT NULL,
  `medication_stop_date6` date DEFAULT NULL,
  `medication7` text DEFAULT NULL,
  `medication_start_date7` date DEFAULT NULL,
  `medication_stop_date7` date DEFAULT NULL,
  `medication8` text DEFAULT NULL,
  `medication_start_date8` date DEFAULT NULL,
  `medication_stop_date8` date DEFAULT NULL,
  `medication9` text DEFAULT NULL,
  `medication_start_date9` date DEFAULT NULL,
  `medication_stop_date9` date DEFAULT NULL,
  `medication10` text DEFAULT NULL,
  `medication_start_date10` date DEFAULT NULL,
  `medication_stop_date10` date DEFAULT NULL,
  `med_comments` text DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_clinical_data_ms_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_clinical_investigations_als`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_clinical_investigations_als` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mri_not_available` varchar(255) DEFAULT NULL,
  `mri_date` date DEFAULT NULL,
  `mri_findings` enum('normal','abnormal_ncs','abnormal_cs','nav') DEFAULT NULL,
  `mri_comments` text DEFAULT NULL,
  `ct_not_available` varchar(255) DEFAULT NULL,
  `ct_date` date DEFAULT NULL,
  `ct_findings` enum('normal','abnormal_ncs','abnormal_cs','nav') DEFAULT NULL,
  `ct_comments` text DEFAULT NULL,
  `ecas_not_done` varchar(255) DEFAULT NULL,
  `ecas_date` date DEFAULT NULL,
  `ecas_mode` enum('oral','written') DEFAULT NULL,
  `ecas_language` varchar(255) DEFAULT NULL,
  `ecas_verbal_fluency` varchar(255) DEFAULT NULL,
  `ecas_executive` varchar(255) DEFAULT NULL,
  `ecas_memory` varchar(255) DEFAULT NULL,
  `ecas_visuospatial` varchar(255) DEFAULT NULL,
  `ecas_total_score` varchar(255) DEFAULT NULL,
  `als_cbs_not_done` varchar(255) DEFAULT NULL,
  `als_cbs_score` varchar(255) DEFAULT NULL,
  `alsfrs_not_done` varchar(255) DEFAULT NULL,
  `alsfrs_score` varchar(255) DEFAULT NULL,
  `pulmonary_function_tests_not_done` varchar(255) DEFAULT NULL,
  `pulmonary_function_tests_date_performed` date DEFAULT NULL,
  `pulmonary_function_tests_fvc` varchar(255) DEFAULT NULL,
  `pulmonary_function_tests_svc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_clinical_investigations_als_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_clinical_investigations_ms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_clinical_investigations_ms` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ms_mri_not_available` varchar(255) DEFAULT NULL,
  `ms_mri_date` date DEFAULT NULL,
  `ms_mri_findings` enum('normal','abnormal_ncs','abnormal_cs','nav') DEFAULT NULL,
  `ms_mri_comments` text DEFAULT NULL,
  `msSpine_not_available` varchar(255) DEFAULT NULL,
  `msSpine_date` date DEFAULT NULL,
  `msSpine_findings` enum('normal','abnormal_ncs','abnormal_cs','nav') DEFAULT NULL,
  `msSpine_comments` text DEFAULT NULL,
  `lp_not_done` varchar(255) DEFAULT NULL,
  `lp_date` date DEFAULT NULL,
  `lp_findings` enum('normal','abnormal_ncs','abnormal_cs','nav') DEFAULT NULL,
  `lp_comments` text DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_clinical_investigations_ms_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_demographics_tosi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_demographics_tosi` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('Male','Female') DEFAULT NULL,
  `age` varchar(255) DEFAULT NULL,
  `race` enum('caucasian','african_american','native_american','hispanic_latino','ashkenazi_jew','asian','other') DEFAULT NULL,
  `race_specify` varchar(255) DEFAULT NULL,
  `status` enum('active','deceased') DEFAULT NULL,
  `date_of_death` date DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_demographics_tosi_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_genetics_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_genetics_summary` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Date_taken` date DEFAULT NULL,
  `Candidate_Age` varchar(255) DEFAULT NULL,
  `Window_Difference` varchar(255) DEFAULT NULL,
  `Genetic_completed` enum('yes','no','unknown') DEFAULT NULL,
  `Genetic_completed_comment` text DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_genetics_summary_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_medications_als`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_medications_als` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `riluzole_treatment` enum('yes','no') DEFAULT NULL,
  `experimental_treatments` text DEFAULT NULL,
  `other_medication` text DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_medications_als_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_neuropsychology_evaluation_qpn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_neuropsychology_evaluation_qpn` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Date_taken` date DEFAULT NULL,
  `Candidate_Age` varchar(255) DEFAULT NULL,
  `Window_Difference` varchar(255) DEFAULT NULL,
  `HVLT_Trial_1_Raw` decimal(10,0) DEFAULT NULL,
  `HVLT_Trial_1_Raw_status` enum('not_answered') DEFAULT NULL,
  `HVLT_Trial_2_Raw` decimal(10,0) DEFAULT NULL,
  `HVLT_Trial_2_Raw_status` enum('not_answered') DEFAULT NULL,
  `HVLT_Trial_3_Raw` decimal(10,0) DEFAULT NULL,
  `HVLT_Trial_3_Raw_status` enum('not_answered') DEFAULT NULL,
  `HVLT_Trial_total_raw` decimal(10,0) DEFAULT NULL,
  `HVLT_Trial_total_raw_status` enum('not_answered') DEFAULT NULL,
  `HVLT_Trial_4_delayed_Raw` decimal(10,0) DEFAULT NULL,
  `HVLT_Trial_4_delayed_Raw_status` enum('not_answered') DEFAULT NULL,
  `RCFT_Delayed_raw_score` decimal(10,0) DEFAULT NULL,
  `RCFT_Delayed_raw_score_status` enum('not_answered') DEFAULT NULL,
  `Digit_Sequencing_Raw_score` decimal(10,0) DEFAULT NULL,
  `Digit_Sequencing_Raw_score_status` enum('not_answered') DEFAULT NULL,
  `TMT_A_time_seconds_Raw` decimal(10,0) DEFAULT NULL,
  `TMT_A_time_seconds_Raw_status` enum('not_answered') DEFAULT NULL,
  `Clock_command_Raw_score` decimal(10,0) DEFAULT NULL,
  `Clock_command_Raw_score_status` enum('not_answered') DEFAULT NULL,
  `Clock_Copy_Raw_score` decimal(10,0) DEFAULT NULL,
  `Clock_Copy_Raw_score_status` enum('not_answered') DEFAULT NULL,
  `RCFT_Copy_Raw` decimal(10,0) DEFAULT NULL,
  `RCFT_Copy_Raw_status` enum('not_answered') DEFAULT NULL,
  `TMT_B_time_seconds_RAW` decimal(10,0) DEFAULT NULL,
  `TMT_B_time_seconds_RAW_status` enum('not_answered') DEFAULT NULL,
  `Stroop_word` decimal(10,0) DEFAULT NULL,
  `Stroop_word_status` enum('not_answered') DEFAULT NULL,
  `Stroop_colour` decimal(10,0) DEFAULT NULL,
  `Stroop_colour_status` enum('not_answered') DEFAULT NULL,
  `Stroop_ink` decimal(10,0) DEFAULT NULL,
  `Stroop_ink_status` enum('not_answered') DEFAULT NULL,
  `Letter_Fluency_F_Raw` decimal(10,0) DEFAULT NULL,
  `Letter_Fluency_F_Raw_status` enum('not_answered') DEFAULT NULL,
  `Letter_Fluency_A_Raw` decimal(10,0) DEFAULT NULL,
  `Letter_Fluency_A_Raw_status` enum('not_answered') DEFAULT NULL,
  `Letter_Fluency_S_Raw` decimal(10,0) DEFAULT NULL,
  `Letter_Fluency_S_Raw_status` enum('not_answered') DEFAULT NULL,
  `Letter_Fluency_Total_Raw` decimal(10,0) DEFAULT NULL,
  `Letter_Fluency_Total_Raw_status` enum('not_answered') DEFAULT NULL,
  `Brixton_Error_Raw` decimal(10,0) DEFAULT NULL,
  `Brixton_Error_Raw_status` enum('not_answered') DEFAULT NULL,
  `Semantic_Fluency_Animals_Raw` decimal(10,0) DEFAULT NULL,
  `Semantic_Fluency_Animals_Raw_status` enum('not_answered') DEFAULT NULL,
  `Semantic_Fluency_Actions_Raw` decimal(10,0) DEFAULT NULL,
  `Semantic_Fluency_Actions_Raw_status` enum('not_answered') DEFAULT NULL,
  `BNT_total_Raw` decimal(10,0) DEFAULT NULL,
  `BNT_total_Raw_status` enum('not_answered') DEFAULT NULL,
  `MoCA_Raw` decimal(10,0) DEFAULT NULL,
  `MoCA_Raw_status` enum('not_answered') DEFAULT NULL,
  `UPDRS_Score` decimal(10,0) DEFAULT NULL,
  `UPDRS_Score_status` enum('not_answered') DEFAULT NULL,
  `Normal_cognition` enum('1','2','not_answered') DEFAULT NULL,
  `Subjective_complaint` enum('yes','no','not_answered') DEFAULT NULL,
  `Functional_impact` enum('yes','no','not_answered') DEFAULT NULL,
  `Comments` text DEFAULT NULL,
  `Comments_status` enum('not_answered') DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_neuropsychology_evaluation_qpn_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `i_staging_als`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `i_staging_als` (
  `CommentID` varchar(255) NOT NULL DEFAULT '',
  `UserID` varchar(255) DEFAULT NULL,
  `Examiner` varchar(255) DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `mitos_date` date DEFAULT NULL,
  `mitos_staging` enum('stage_1','stage_2','stage_3','stage_4','stage_5','not_available') DEFAULT NULL,
  `kings_date` date DEFAULT NULL,
  `kings_staging` enum('stage_0','stage_1','stage_2','stage_3','stage_4','stage_5','not_available') DEFAULT NULL,
  PRIMARY KEY (`CommentID`),
  CONSTRAINT `fk_i_staging_als_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language` (
  `language_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `language_code` varchar(255) NOT NULL,
  `language_label` varchar(255) NOT NULL,
  PRIMARY KEY (`language_id`),
  UNIQUE KEY `language_code` (`language_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `medhub_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medhub_token` (
  `CandidateID` int(6) NOT NULL,
  `Token` varchar(255) NOT NULL,
  `Used` tinyint(1) NOT NULL DEFAULT 0,
  `EntryDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `ExpiryDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ConsentType` enum('patient','control','substitute') NOT NULL,
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CandidateID`,`Token`),
  UNIQUE KEY `token_unique` (`Token`),
  CONSTRAINT `FK_medhub_token_CandidateID` FOREIGN KEY (`CandidateID`) REFERENCES `candidate` (`CandID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `medhub_token_purged`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medhub_token_purged` (
  `PSCID` varchar(50) NOT NULL,
  `Token` varchar(255) NOT NULL,
  `EntryDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ExpiryDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ConsentType` text NOT NULL,
  PRIMARY KEY (`Token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(10) unsigned NOT NULL,
  `instrument` varchar(255) DEFAULT NULL,
  `date_taken` date DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `data_dir` varchar(255) NOT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `hide_file` tinyint(1) DEFAULT 0,
  `last_modified` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `language_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `file_name` (`file_name`),
  KEY `session_id` (`session_id`),
  KEY `instrument` (`instrument`),
  KEY `FK_media_language` (`language_id`),
  CONSTRAINT `FK_media_language` FOREIGN KEY (`language_id`) REFERENCES `language` (`language_id`),
  CONSTRAINT `media_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `session` (`ID`),
  CONSTRAINT `media_ibfk_2` FOREIGN KEY (`instrument`) REFERENCES `test_names` (`Test_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `meegqc_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meegqc_file` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `BidsFileID` int(10) unsigned NOT NULL,
  `Category` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `meegqc_file_bids_file_id_unique` (`BidsFileID`),
  CONSTRAINT `meegqc_file_bids_file_id_fk` FOREIGN KEY (`BidsFileID`) REFERENCES `bids_file` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `meegqc_file_acquisition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meegqc_file_acquisition` (
  `MeegqcFileID` int(10) unsigned NOT NULL,
  `AcquisitionFileID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`MeegqcFileID`,`AcquisitionFileID`),
  KEY `meegqc_file_acquisition_acquisition_file_id_fk_idx` (`AcquisitionFileID`),
  CONSTRAINT `meegqc_file_acquisition_acquisition_file_id_fk` FOREIGN KEY (`AcquisitionFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE,
  CONSTRAINT `meegqc_file_acquisition_meegqc_file_id_fk` FOREIGN KEY (`MeegqcFileID`) REFERENCES `meegqc_file` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `meg_ctf_head_shape_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meg_ctf_head_shape_file` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `BidsInfoID` int(10) unsigned DEFAULT NULL,
  `Path` varchar(255) NOT NULL,
  `InsertTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Blake2bHash` varchar(128) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `meg_ctf_head_shape_file_bids_info_id_fk_idx` (`BidsInfoID`),
  CONSTRAINT `meg_ctf_head_shape_file_bids_info_id_fk` FOREIGN KEY (`BidsInfoID`) REFERENCES `bids_file` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `meg_ctf_head_shape_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meg_ctf_head_shape_point` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned NOT NULL,
  `Name` varchar(255) NOT NULL,
  `X` decimal(10,6) NOT NULL,
  `Y` decimal(10,6) NOT NULL,
  `Z` decimal(10,6) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `meg_ctf_head_shape_point_file_id_fk_idx` (`FileID`),
  CONSTRAINT `meg_ctf_head_shape_point_file_id_fk` FOREIGN KEY (`FileID`) REFERENCES `meg_ctf_head_shape_file` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modules` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Active` enum('Y','N') NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `modules_id` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `MRICandidateErrors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MRICandidateErrors` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TimeRun` timestamp NOT NULL DEFAULT current_timestamp(),
  `SeriesUID` varchar(64) DEFAULT NULL,
  `TarchiveID` int(11) DEFAULT NULL,
  `MincFile` varchar(255) DEFAULT NULL,
  `PatientName` varchar(255) DEFAULT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `PhaseEncodingDirection` varchar(3) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_tarchive_MRICandidateError_1` (`TarchiveID`),
  CONSTRAINT `FK_tarchive_MRICandidateError_1` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_processing_protocol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_processing_protocol` (
  `ProcessProtocolID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `ProtocolFile` varchar(255) NOT NULL DEFAULT '',
  `FileType` varchar(12) DEFAULT NULL,
  `Tool` varchar(255) NOT NULL DEFAULT '',
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  `md5sum` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`ProcessProtocolID`),
  KEY `FK_mri_processing_protocol_FileTypes` (`FileType`),
  CONSTRAINT `FK_mri_processing_protocol_FileTypes` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `CenterID` int(10) unsigned DEFAULT NULL,
  `ScannerID` int(10) unsigned DEFAULT NULL,
  `Scan_type` int(10) unsigned NOT NULL DEFAULT 0,
  `TR_min` decimal(10,4) DEFAULT NULL,
  `TR_max` decimal(10,4) DEFAULT NULL,
  `TE_min` decimal(10,4) DEFAULT NULL,
  `TE_max` decimal(10,4) DEFAULT NULL,
  `TI_min` decimal(10,4) DEFAULT NULL,
  `TI_max` decimal(10,4) DEFAULT NULL,
  `slice_thickness_min` decimal(9,4) DEFAULT NULL,
  `slice_thickness_max` decimal(9,4) DEFAULT NULL,
  `xspace_min` int(4) DEFAULT NULL,
  `xspace_max` int(4) DEFAULT NULL,
  `yspace_min` int(4) DEFAULT NULL,
  `yspace_max` int(4) DEFAULT NULL,
  `zspace_min` int(4) DEFAULT NULL,
  `zspace_max` int(4) DEFAULT NULL,
  `xstep_min` decimal(9,4) DEFAULT NULL,
  `xstep_max` decimal(9,4) DEFAULT NULL,
  `ystep_min` decimal(9,4) DEFAULT NULL,
  `ystep_max` decimal(9,4) DEFAULT NULL,
  `zstep_min` decimal(9,4) DEFAULT NULL,
  `zstep_max` decimal(9,4) DEFAULT NULL,
  `time_min` int(4) DEFAULT NULL,
  `time_max` int(4) DEFAULT NULL,
  `image_type` varchar(255) DEFAULT NULL,
  `series_description_regex` varchar(255) DEFAULT NULL,
  `MriProtocolGroupID` int(4) unsigned NOT NULL,
  `PhaseEncodingDirection` varchar(3) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_mri_protocol_1` (`ScannerID`),
  KEY `FK_mri_protocol_group_ID_1` (`MriProtocolGroupID`),
  KEY `CenterID` (`CenterID`),
  CONSTRAINT `FK_mri_protocol_1` FOREIGN KEY (`ScannerID`) REFERENCES `mri_scanner` (`ID`),
  CONSTRAINT `FK_mri_protocol_group_ID_1` FOREIGN KEY (`MriProtocolGroupID`) REFERENCES `mri_protocol_group` (`MriProtocolGroupID`),
  CONSTRAINT `mri_protocol_ibfk_1` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_checks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_checks` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Scan_type` int(11) unsigned DEFAULT NULL,
  `Severity` enum('warning','exclude') DEFAULT NULL,
  `Header` varchar(255) DEFAULT NULL,
  `ValidMin` decimal(10,4) DEFAULT NULL,
  `ValidMax` decimal(10,4) DEFAULT NULL,
  `ValidRegex` varchar(255) DEFAULT NULL,
  `MriProtocolChecksGroupID` int(4) unsigned NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `Scan_type` (`Scan_type`),
  KEY `FK_mri_protocol_checks_group_ID_1` (`MriProtocolChecksGroupID`),
  CONSTRAINT `FK_mriProtocolChecks_ScanType` FOREIGN KEY (`Scan_type`) REFERENCES `mri_scan_type` (`ID`),
  CONSTRAINT `FK_mri_protocol_checks_group_ID_1` FOREIGN KEY (`MriProtocolChecksGroupID`) REFERENCES `mri_protocol_checks_group` (`MriProtocolChecksGroupID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_checks_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_checks_group` (
  `MriProtocolChecksGroupID` int(4) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`MriProtocolChecksGroupID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_checks_group_target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_checks_group_target` (
  `MriProtocolChecksGroupTargetID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `MriProtocolChecksGroupID` int(4) unsigned NOT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `CohortID` int(10) unsigned DEFAULT NULL,
  `Visit_label` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MriProtocolChecksGroupTargetID`),
  KEY `FK_mri_protocol_checks_group_target_1` (`MriProtocolChecksGroupID`),
  KEY `FK_mri_protocol_checks_group_target_2` (`ProjectID`),
  KEY `FK_mri_protocol_checks_group_target_3` (`CohortID`),
  CONSTRAINT `FK_mri_protocol_checks_group_target_1` FOREIGN KEY (`MriProtocolChecksGroupID`) REFERENCES `mri_protocol_checks_group` (`MriProtocolChecksGroupID`),
  CONSTRAINT `FK_mri_protocol_checks_group_target_2` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`),
  CONSTRAINT `FK_mri_protocol_checks_group_target_3` FOREIGN KEY (`CohortID`) REFERENCES `cohort` (`CohortID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_group` (
  `MriProtocolGroupID` int(4) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`MriProtocolGroupID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_group_target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_group_target` (
  `MriProtocolGroupTargetID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `MriProtocolGroupID` int(4) unsigned NOT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `CohortID` int(10) unsigned DEFAULT NULL,
  `Visit_label` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MriProtocolGroupTargetID`),
  KEY `FK_mri_protocol_group_target_1` (`MriProtocolGroupID`),
  KEY `FK_mri_protocol_group_target_2` (`ProjectID`),
  KEY `FK_mri_protocol_group_target_3` (`CohortID`),
  CONSTRAINT `FK_mri_protocol_group_target_1` FOREIGN KEY (`MriProtocolGroupID`) REFERENCES `mri_protocol_group` (`MriProtocolGroupID`),
  CONSTRAINT `FK_mri_protocol_group_target_2` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`),
  CONSTRAINT `FK_mri_protocol_group_target_3` FOREIGN KEY (`CohortID`) REFERENCES `cohort` (`CohortID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_protocol_violated_scans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_protocol_violated_scans` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `PSCID` varchar(255) DEFAULT NULL,
  `TarchiveID` int(11) DEFAULT NULL,
  `time_run` datetime DEFAULT NULL,
  `series_description` varchar(255) DEFAULT NULL,
  `minc_location` varchar(255) DEFAULT NULL,
  `PatientName` varchar(255) DEFAULT NULL,
  `TR_range` varchar(255) DEFAULT NULL,
  `TE_range` varchar(255) DEFAULT NULL,
  `TI_range` varchar(255) DEFAULT NULL,
  `slice_thickness_range` varchar(255) DEFAULT NULL,
  `xspace_range` varchar(255) DEFAULT NULL,
  `yspace_range` varchar(255) DEFAULT NULL,
  `zspace_range` varchar(255) DEFAULT NULL,
  `xstep_range` varchar(255) DEFAULT NULL,
  `ystep_range` varchar(255) DEFAULT NULL,
  `zstep_range` varchar(255) DEFAULT NULL,
  `time_range` varchar(255) DEFAULT NULL,
  `SeriesUID` varchar(64) DEFAULT NULL,
  `image_type` varchar(255) DEFAULT NULL,
  `MriProtocolGroupID` int(4) unsigned DEFAULT NULL,
  `PhaseEncodingDirection` varchar(3) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `TarchiveID` (`TarchiveID`),
  KEY `FK_mri_violated_2` (`MriProtocolGroupID`),
  KEY `fk_mri_protocol_violated_scans_candidate` (`CandID`),
  CONSTRAINT `FK_mri_violated_1` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`),
  CONSTRAINT `FK_mri_violated_2` FOREIGN KEY (`MriProtocolGroupID`) REFERENCES `mri_protocol_group` (`MriProtocolGroupID`),
  CONSTRAINT `fk_mri_protocol_violated_scans_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_scanner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_scanner` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Manufacturer` varchar(255) DEFAULT NULL,
  `Model` varchar(255) DEFAULT NULL,
  `Serial_number` varchar(255) DEFAULT NULL,
  `Software` varchar(255) DEFAULT NULL,
  `CandID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_mri_scanner_1` (`CandID`),
  CONSTRAINT `FK_mri_scanner_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_scan_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_scan_type` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Scan_type` text NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UK_mri_scan_type_name` (`Scan_type`) USING HASH
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_upload` (
  `UploadID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UploadedBy` varchar(255) NOT NULL DEFAULT '',
  `UploadDate` datetime DEFAULT NULL,
  `UploadLocation` varchar(255) NOT NULL DEFAULT '',
  `DecompressedLocation` varchar(255) NOT NULL DEFAULT '',
  `InsertionComplete` tinyint(1) NOT NULL DEFAULT 0,
  `Inserting` tinyint(1) DEFAULT NULL,
  `PatientName` varchar(255) NOT NULL DEFAULT '',
  `number_of_mincInserted` int(11) DEFAULT NULL,
  `number_of_mincCreated` int(11) DEFAULT NULL,
  `TarchiveID` int(11) DEFAULT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `IsCandidateInfoValidated` tinyint(1) DEFAULT NULL,
  `IsTarchiveValidated` tinyint(1) NOT NULL DEFAULT 0,
  `IsPhantom` enum('N','Y') NOT NULL DEFAULT 'N',
  PRIMARY KEY (`UploadID`),
  KEY `SessionID` (`SessionID`),
  KEY `TarchiveID` (`TarchiveID`),
  CONSTRAINT `FK_mriupload_SessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `FK_mriupload_TarchiveID` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_upload_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_upload_rel` (
  `UploadRelID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UploadID` int(10) unsigned NOT NULL,
  `HrrtArchiveID` int(11) DEFAULT NULL,
  PRIMARY KEY (`UploadRelID`),
  KEY `FK_mriuploadrel_UploadID` (`UploadID`),
  KEY `FK_mriuploadrel_HrrtArchiveID` (`HrrtArchiveID`),
  CONSTRAINT `FK_mriuploadrel_HrrtArchiveID` FOREIGN KEY (`HrrtArchiveID`) REFERENCES `hrrt_archive` (`HrrtArchiveID`),
  CONSTRAINT `FK_mriuploadrel_UploadID` FOREIGN KEY (`UploadID`) REFERENCES `mri_upload` (`UploadID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mri_violations_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mri_violations_log` (
  `LogID` int(11) NOT NULL AUTO_INCREMENT,
  `TimeRun` timestamp NOT NULL DEFAULT current_timestamp(),
  `SeriesUID` varchar(64) DEFAULT NULL,
  `TarchiveID` int(11) DEFAULT NULL,
  `MincFile` varchar(255) DEFAULT NULL,
  `PatientName` varchar(255) DEFAULT NULL,
  `CandID` int(6) DEFAULT NULL,
  `Visit_label` varchar(255) DEFAULT NULL,
  `CheckID` int(11) DEFAULT NULL,
  `Scan_type` int(11) unsigned DEFAULT NULL,
  `Severity` enum('warning','exclude') DEFAULT NULL,
  `Header` varchar(255) DEFAULT NULL,
  `Value` varchar(255) DEFAULT NULL,
  `ValidRange` varchar(255) DEFAULT NULL,
  `ValidRegex` varchar(255) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `MriProtocolChecksGroupID` int(4) unsigned DEFAULT NULL,
  `PhaseEncodingDirection` varchar(3) DEFAULT NULL,
  `EchoNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`LogID`),
  KEY `FK_tarchive_mriViolationsLog_1` (`TarchiveID`),
  KEY `FK_mri_checks_group_1` (`MriProtocolChecksGroupID`),
  KEY `fk_mri_violations_log_candidate` (`CandID`),
  CONSTRAINT `FK_mri_checks_group_1` FOREIGN KEY (`MriProtocolChecksGroupID`) REFERENCES `mri_protocol_checks_group` (`MriProtocolChecksGroupID`),
  CONSTRAINT `FK_tarchive_mriViolationsLog_1` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`),
  CONSTRAINT `fk_mri_violations_log_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `module_id` int(10) unsigned NOT NULL,
  `service_id` int(10) unsigned NOT NULL,
  `date_sent` timestamp NOT NULL DEFAULT current_timestamp(),
  `trigger_user` int(10) unsigned NOT NULL,
  `target_user` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_notification_history_1` (`trigger_user`),
  KEY `FK_notification_history_2` (`target_user`),
  CONSTRAINT `FK_notification_history_1` FOREIGN KEY (`trigger_user`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_notification_history_2` FOREIGN KEY (`target_user`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_modules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `module_name` varchar(100) NOT NULL,
  `operation_type` varchar(100) NOT NULL,
  `as_admin` enum('Y','N') NOT NULL DEFAULT 'N',
  `template_file` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `module_name_2` (`module_name`,`operation_type`),
  KEY `module_name` (`module_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_modules_perm_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_modules_perm_rel` (
  `notification_module_id` int(10) unsigned NOT NULL,
  `perm_id` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`notification_module_id`,`perm_id`),
  KEY `FK_notification_modules_perm_rel_2` (`perm_id`),
  CONSTRAINT `FK_notification_modules_perm_rel_1` FOREIGN KEY (`notification_module_id`) REFERENCES `notification_modules` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_notification_modules_perm_rel_2` FOREIGN KEY (`perm_id`) REFERENCES `permissions` (`permID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_modules_services_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_modules_services_rel` (
  `module_id` int(10) unsigned NOT NULL,
  `service_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`module_id`,`service_id`),
  KEY `FK_notification_modules_services_rel_1` (`module_id`),
  KEY `FK_notification_modules_services_rel_2` (`service_id`),
  CONSTRAINT `FK_notification_modules_services_rel_1` FOREIGN KEY (`module_id`) REFERENCES `notification_modules` (`id`),
  CONSTRAINT `FK_notification_modules_services_rel_2` FOREIGN KEY (`service_id`) REFERENCES `notification_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_services` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `service` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service` (`service`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_spool`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_spool` (
  `NotificationID` int(11) NOT NULL AUTO_INCREMENT,
  `NotificationTypeID` int(11) NOT NULL DEFAULT 0,
  `ProcessID` int(11) NOT NULL DEFAULT 0,
  `TimeSpooled` datetime DEFAULT NULL,
  `Message` text DEFAULT NULL,
  `Error` enum('Y','N') DEFAULT NULL,
  `Verbose` enum('Y','N') NOT NULL DEFAULT 'N',
  `Sent` enum('N','Y') NOT NULL DEFAULT 'N',
  `CenterID` int(10) unsigned DEFAULT NULL,
  `Origin` varchar(255) DEFAULT NULL,
  `Active` enum('Y','N') NOT NULL DEFAULT 'Y',
  PRIMARY KEY (`NotificationID`),
  KEY `FK_notification_spool_1` (`NotificationTypeID`),
  KEY `FK_notification_spool_2` (`CenterID`),
  CONSTRAINT `FK_notification_spool_1` FOREIGN KEY (`NotificationTypeID`) REFERENCES `notification_types` (`NotificationTypeID`),
  CONSTRAINT `FK_notification_spool_2` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notification_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_types` (
  `NotificationTypeID` int(11) NOT NULL AUTO_INCREMENT,
  `Type` varchar(255) NOT NULL DEFAULT '',
  `private` tinyint(1) DEFAULT 0,
  `Description` text DEFAULT NULL,
  PRIMARY KEY (`NotificationTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `OPAL_appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OPAL_appointments` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `apptCode` varchar(255) DEFAULT NULL,
  `CreateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  PRIMARY KEY (`ID`),
  KEY `FK_OPAL_appointments_1` (`CandID`),
  CONSTRAINT `FK_OPAL_appointments_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `OPAL_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OPAL_diagnoses` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `DiagnosesCode` varchar(200) NOT NULL,
  `CreateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ImportDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  PRIMARY KEY (`ID`),
  KEY `FK_OPAL_diagnoses_1` (`CandID`),
  CONSTRAINT `FK_OPAL_diagnoses_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `OPAL_labs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OPAL_labs` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `LabtestName` varchar(200) NOT NULL,
  `SpecimenCollectionDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ImportDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  PRIMARY KEY (`ID`),
  KEY `FK_OPAL_labs_1` (`CandID`),
  CONSTRAINT `FK_OPAL_labs_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `OPAL_questionnaires`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OPAL_questionnaires` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) DEFAULT NULL,
  `CreateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `QuestionnaireTitle` text DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  PRIMARY KEY (`ID`),
  KEY `FK_OPAL_questionnaires_1` (`CandID`),
  CONSTRAINT `FK_OPAL_questionnaires_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `openid_connect_csrf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `openid_connect_csrf` (
  `State` varchar(64) NOT NULL,
  `OpenIDProviderID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Nonce` varchar(64) NOT NULL,
  `Created` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`State`),
  UNIQUE KEY `State` (`State`),
  KEY `FK_openid_provider` (`OpenIDProviderID`),
  CONSTRAINT `FK_openid_provider` FOREIGN KEY (`OpenIDProviderID`) REFERENCES `openid_connect_providers` (`OpenIDProviderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `openid_connect_providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `openid_connect_providers` (
  `OpenIDProviderID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `BaseURI` text NOT NULL,
  `ClientID` text NOT NULL,
  `ClientSecret` text NOT NULL,
  `RedirectURI` text NOT NULL,
  PRIMARY KEY (`OpenIDProviderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_candidate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_candidate` (
  `ParameterCandidateID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `ParameterTypeID` int(10) unsigned NOT NULL DEFAULT 0,
  `Value` varchar(255) DEFAULT NULL,
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ParameterCandidateID`),
  KEY `candidate_type` (`CandID`,`ParameterTypeID`),
  KEY `parameter_value` (`ParameterTypeID`,`Value`(64)),
  CONSTRAINT `FK_parameter_candidate_1` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`),
  CONSTRAINT `FK_parameter_candidate_2` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='per-candidate equivalent of parameter_session';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_file` (
  `ParameterFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileID` int(10) unsigned NOT NULL DEFAULT 0,
  `ParameterTypeID` int(10) unsigned NOT NULL DEFAULT 0,
  `Value` longtext DEFAULT NULL,
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ParameterFileID`),
  UNIQUE KEY `file_type_uniq` (`FileID`,`ParameterTypeID`),
  KEY `parameter_value` (`ParameterTypeID`,`Value`(64)),
  CONSTRAINT `FK_parameter_file_1` FOREIGN KEY (`FileID`) REFERENCES `files` (`FileID`),
  CONSTRAINT `FK_parameter_file_2` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_project` (
  `ParameterProjectID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectID` int(10) unsigned NOT NULL DEFAULT 0,
  `ParameterTypeID` int(10) unsigned NOT NULL DEFAULT 0,
  `Value` text DEFAULT NULL,
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ParameterProjectID`),
  UNIQUE KEY `project_type` (`ProjectID`,`ParameterTypeID`),
  KEY `parameter_value` (`ParameterTypeID`,`Value`(64)),
  CONSTRAINT `FK_parameter_project_1` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_parameter_project_2` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_session` (
  `ParameterSessionID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned NOT NULL DEFAULT 0,
  `ParameterTypeID` int(10) unsigned NOT NULL DEFAULT 0,
  `Value` varchar(255) DEFAULT NULL,
  `InsertTime` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ParameterSessionID`),
  KEY `session_type` (`SessionID`,`ParameterTypeID`),
  KEY `parameter_value` (`ParameterTypeID`,`Value`(64)),
  CONSTRAINT `FK_parameter_session_1` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_parameter_session_2` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_type` (
  `ParameterTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL DEFAULT '',
  `Alias` varchar(255) DEFAULT NULL,
  `Type` text DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `RangeMin` double DEFAULT NULL,
  `RangeMax` double DEFAULT NULL,
  `SourceField` text DEFAULT NULL,
  `SourceFrom` varchar(255) DEFAULT NULL,
  `SourceCondition` text DEFAULT NULL,
  `Queryable` tinyint(1) DEFAULT 1,
  `IsFile` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`ParameterTypeID`),
  UNIQUE KEY `name_sourceFrom_index` (`Name`,`SourceFrom`),
  KEY `name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='dictionary of all the variables in the project';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_type_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_type_category` (
  `ParameterTypeCategoryID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `Type` enum('Metavars','Instrument') DEFAULT 'Metavars',
  PRIMARY KEY (`ParameterTypeCategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_type_category_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_type_category_rel` (
  `ParameterTypeID` int(11) unsigned NOT NULL DEFAULT 0,
  `ParameterTypeCategoryID` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ParameterTypeCategoryID`,`ParameterTypeID`),
  KEY `FK_parameter_type_category_rel_1` (`ParameterTypeID`),
  CONSTRAINT `FK_parameter_type_category_rel_1` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`) ON DELETE CASCADE,
  CONSTRAINT `FK_parameter_type_category_rel_2` FOREIGN KEY (`ParameterTypeCategoryID`) REFERENCES `parameter_type_category` (`ParameterTypeCategoryID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_type_override`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_type_override` (
  `Name` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL,
  PRIMARY KEY (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parameter_type_project_visibility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parameter_type_project_visibility` (
  `ParameterTypeID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  `visibility` enum('private','open','registered','controlled') DEFAULT NULL,
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ParameterTypeID`,`ProjectID`),
  KEY `FK_parameter_type_project_visibility_ParameterTypeID` (`ParameterTypeID`),
  KEY `FK_parameter_type_project_visibility_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_parameter_type_project_visibility_ParameterTypeID` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`) ON DELETE CASCADE,
  CONSTRAINT `FK_parameter_type_project_visibility_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `participant_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant_accounts` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `SessionID` int(6) DEFAULT NULL,
  `Test_name` varchar(255) DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Status` enum('Created','Sent','In Progress','Complete') DEFAULT NULL,
  `OneTimePassword` varchar(16) DEFAULT NULL,
  `CommentID` varchar(255) DEFAULT NULL,
  `UserEaseRating` varchar(1) DEFAULT NULL,
  `UserComments` text DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_participant_accounts_flag` (`CommentID`),
  CONSTRAINT `fk_participant_accounts_flag` FOREIGN KEY (`CommentID`) REFERENCES `flag` (`CommentID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `participant_emails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant_emails` (
  `Test_name` varchar(255) NOT NULL,
  `DefaultEmail` mediumtext DEFAULT NULL,
  PRIMARY KEY (`Test_name`),
  CONSTRAINT `fk_participant_emails_1` FOREIGN KEY (`Test_name`) REFERENCES `test_names` (`Test_name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `participant_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant_status` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `UserID` varchar(255) DEFAULT NULL,
  `entry_staff` varchar(255) DEFAULT NULL,
  `data_entry_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `participant_status` int(10) unsigned DEFAULT NULL,
  `participant_suboptions` int(10) unsigned DEFAULT NULL,
  `reason_specify` text DEFAULT NULL,
  `reason_specify_status` enum('dnk','not_applicable','refusal','not_answered') DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `CandID` (`CandID`),
  UNIQUE KEY `ID` (`ID`),
  KEY `fk_participant_status_1_idx` (`participant_status`),
  KEY `fk_participant_status_2_idx` (`participant_suboptions`),
  CONSTRAINT `fk_participant_status_1` FOREIGN KEY (`participant_status`) REFERENCES `participant_status_options` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_participant_status_2` FOREIGN KEY (`participant_suboptions`) REFERENCES `participant_status_options` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_participant_status_3` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `participant_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant_status_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `entry_staff` varchar(255) DEFAULT NULL,
  `data_entry_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `participant_status` int(11) DEFAULT NULL,
  `reason_specify` varchar(255) DEFAULT NULL,
  `reason_specify_status` enum('not_answered') DEFAULT NULL,
  `participant_subOptions` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`),
  KEY `fk_participant_status_history_candidate` (`CandID`),
  CONSTRAINT `fk_participant_status_history_candidate` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `participant_status_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participant_status_options` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Description` varchar(255) DEFAULT NULL,
  `Required` tinyint(1) DEFAULT NULL,
  `parentID` int(10) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `permID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) NOT NULL DEFAULT '',
  `description` varchar(255) NOT NULL DEFAULT '',
  `moduleID` int(11) unsigned DEFAULT NULL,
  `action` enum('View','Create','Edit','Review','Download','Upload','Delete','View/Create','View/Edit','View/Review','View/Download','View/Upload','View/Create/Edit','View/Create/Edit/Review','Create/Edit','Edit/Upload','Edit/Upload/Delete','Edit/Upload/Hide') DEFAULT NULL,
  `categoryID` int(10) NOT NULL DEFAULT 2,
  PRIMARY KEY (`permID`),
  UNIQUE KEY `code` (`code`),
  KEY `fk_permissions_1_idx` (`categoryID`),
  CONSTRAINT `fk_permissions_1` FOREIGN KEY (`categoryID`) REFERENCES `permissions_category` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `permissions_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions_category` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `Description` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_archive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_archive` (
  `PhysiologicalArchiveID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `Blake2bHash` varchar(128) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  PRIMARY KEY (`PhysiologicalArchiveID`),
  KEY `FK_phys_file_FileID_5` (`PhysiologicalFileID`),
  CONSTRAINT `FK_phys_file_FileID_5` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_channel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_channel` (
  `PhysiologicalChannelID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `PhysiologicalChannelTypeID` int(5) unsigned DEFAULT NULL,
  `PhysiologicalStatusTypeID` int(5) unsigned DEFAULT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `Name` varchar(50) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `SamplingFrequency` int(6) DEFAULT NULL,
  `LowCutoff` decimal(8,3) DEFAULT NULL,
  `HighCutoff` decimal(8,3) DEFAULT NULL,
  `ManualFlag` decimal(5,4) DEFAULT NULL,
  `Notch` int(6) DEFAULT NULL,
  `Reference` varchar(255) DEFAULT NULL,
  `StatusDescription` varchar(255) DEFAULT NULL,
  `Unit` varchar(255) DEFAULT NULL,
  `FilePath` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalChannelID`),
  KEY `FK_phys_file_FileID_2` (`PhysiologicalFileID`),
  KEY `FK_phys_channel_type_TypeID` (`PhysiologicalChannelTypeID`),
  KEY `FK_phys_status_type_TypeID` (`PhysiologicalStatusTypeID`),
  CONSTRAINT `FK_phys_channel_type_TypeID` FOREIGN KEY (`PhysiologicalChannelTypeID`) REFERENCES `physiological_channel_type` (`PhysiologicalChannelTypeID`),
  CONSTRAINT `FK_phys_file_FileID_2` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE,
  CONSTRAINT `FK_phys_status_type_TypeID` FOREIGN KEY (`PhysiologicalStatusTypeID`) REFERENCES `physiological_status_type` (`PhysiologicalStatusTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_channel_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_channel_type` (
  `PhysiologicalChannelTypeID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `ChannelTypeName` varchar(255) NOT NULL,
  `ChannelDescription` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalChannelTypeID`),
  UNIQUE KEY `ChannelTypeName` (`ChannelTypeName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system` (
  `PhysiologicalCoordSystemID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `NameID` int(10) unsigned NOT NULL,
  `TypeID` int(10) unsigned NOT NULL,
  `UnitID` int(10) unsigned NOT NULL,
  `ModalityID` int(5) unsigned NOT NULL,
  `FilePath` varchar(255) DEFAULT NULL,
  `BidsFileID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalCoordSystemID`),
  KEY `FK_PhysCoordSystemType_type` (`TypeID`),
  KEY `FK_PhysCoordSystemName_name` (`NameID`),
  KEY `FK_PhysCoordSystemUnit_unit` (`UnitID`),
  KEY `FK_PhysCoordSystemModality_modality` (`ModalityID`),
  KEY `physiological_coord_system_bids_file_id_fk_idx` (`BidsFileID`),
  CONSTRAINT `FK_PhysCoordSystemModality_modality` FOREIGN KEY (`ModalityID`) REFERENCES `physiological_modality` (`PhysiologicalModalityID`),
  CONSTRAINT `FK_PhysCoordSystemName_name` FOREIGN KEY (`NameID`) REFERENCES `physiological_coord_system_name` (`PhysiologicalCoordSystemNameID`),
  CONSTRAINT `FK_PhysCoordSystemType_type` FOREIGN KEY (`TypeID`) REFERENCES `physiological_coord_system_type` (`PhysiologicalCoordSystemTypeID`),
  CONSTRAINT `FK_PhysCoordSystemUnit_unit` FOREIGN KEY (`UnitID`) REFERENCES `physiological_coord_system_unit` (`PhysiologicalCoordSystemUnitID`),
  CONSTRAINT `physiological_coord_system_bids_file_id_fk` FOREIGN KEY (`BidsFileID`) REFERENCES `bids_file` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system_electrode_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system_electrode_rel` (
  `PhysiologicalCoordSystemID` int(10) unsigned NOT NULL,
  `PhysiologicalElectrodeID` int(10) unsigned NOT NULL,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`PhysiologicalCoordSystemID`,`PhysiologicalElectrodeID`),
  KEY `FK_phys_coord_system_electrode_rel_electrode` (`PhysiologicalElectrodeID`),
  KEY `FK_phys_coord_system_electrode_rel_phys_file` (`PhysiologicalFileID`),
  CONSTRAINT `FK_phys_coord_system_electrode_rel_coord_system` FOREIGN KEY (`PhysiologicalCoordSystemID`) REFERENCES `physiological_coord_system` (`PhysiologicalCoordSystemID`),
  CONSTRAINT `FK_phys_coord_system_electrode_rel_electrode` FOREIGN KEY (`PhysiologicalElectrodeID`) REFERENCES `physiological_electrode` (`PhysiologicalElectrodeID`),
  CONSTRAINT `FK_phys_coord_system_electrode_rel_phys_file` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system_name`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system_name` (
  `PhysiologicalCoordSystemNameID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(25) NOT NULL,
  `Orientation` varchar(5) DEFAULT NULL,
  `Origin` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalCoordSystemNameID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system_point_3d_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system_point_3d_rel` (
  `PhysiologicalCoordSystemID` int(10) unsigned NOT NULL,
  `Point3DID` int(10) unsigned NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalCoordSystemID`,`Point3DID`),
  KEY `fk_phys_coord_system_point_3d_rel_point` (`Point3DID`),
  CONSTRAINT `fk_phys_coord_system_point_3d_rel_coord_system` FOREIGN KEY (`PhysiologicalCoordSystemID`) REFERENCES `physiological_coord_system` (`PhysiologicalCoordSystemID`),
  CONSTRAINT `fk_phys_coord_system_point_3d_rel_point` FOREIGN KEY (`Point3DID`) REFERENCES `point_3d` (`Point3DID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system_type` (
  `PhysiologicalCoordSystemTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) NOT NULL,
  PRIMARY KEY (`PhysiologicalCoordSystemTypeID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_coord_system_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_coord_system_unit` (
  `PhysiologicalCoordSystemUnitID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) NOT NULL,
  `Symbol` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalCoordSystemUnitID`),
  UNIQUE KEY `Name` (`Name`),
  UNIQUE KEY `Symbol` (`Symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_electrode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_electrode` (
  `PhysiologicalElectrodeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalElectrodeTypeID` int(5) unsigned DEFAULT NULL,
  `PhysiologicalElectrodeMaterialID` int(5) unsigned DEFAULT NULL,
  `Name` varchar(50) NOT NULL,
  `Impedance` int(10) DEFAULT NULL,
  `FilePath` varchar(255) DEFAULT NULL,
  `Point3DID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PhysiologicalElectrodeID`),
  KEY `FK_phys_elec_type_ID` (`PhysiologicalElectrodeTypeID`),
  KEY `FK_phys_elec_material_ID` (`PhysiologicalElectrodeMaterialID`),
  KEY `FK_phys_electrode_point_3d` (`Point3DID`),
  CONSTRAINT `FK_phys_elec_material_ID` FOREIGN KEY (`PhysiologicalElectrodeMaterialID`) REFERENCES `physiological_electrode_material` (`PhysiologicalElectrodeMaterialID`),
  CONSTRAINT `FK_phys_elec_type_ID` FOREIGN KEY (`PhysiologicalElectrodeTypeID`) REFERENCES `physiological_electrode_type` (`PhysiologicalElectrodeTypeID`),
  CONSTRAINT `FK_phys_electrode_point_3d` FOREIGN KEY (`Point3DID`) REFERENCES `point_3d` (`Point3DID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_electrode_material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_electrode_material` (
  `PhysiologicalElectrodeMaterialID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `ElectrodeMaterial` varchar(50) NOT NULL,
  PRIMARY KEY (`PhysiologicalElectrodeMaterialID`),
  UNIQUE KEY `ElectrodeMaterial` (`ElectrodeMaterial`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_electrode_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_electrode_type` (
  `PhysiologicalElectrodeTypeID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `ElectrodeType` varchar(50) NOT NULL,
  PRIMARY KEY (`PhysiologicalElectrodeTypeID`),
  UNIQUE KEY `ElectrodeType` (`ElectrodeType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_event_archive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_event_archive` (
  `EventArchiveID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `Blake2bHash` varchar(128) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  PRIMARY KEY (`EventArchiveID`),
  KEY `FK_phy_file_ID` (`PhysiologicalFileID`),
  CONSTRAINT `FK_phy_file_ID` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_event_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_event_file` (
  `EventFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned DEFAULT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `FileType` varchar(20) NOT NULL,
  `FilePath` varchar(255) DEFAULT NULL,
  `LastUpdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `LastWritten` timestamp NOT NULL DEFAULT current_timestamp(),
  `BidsInfoID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`EventFileID`),
  KEY `FK_physio_file_ID` (`PhysiologicalFileID`),
  KEY `FK_event_file_type` (`FileType`),
  KEY `FK_physiological_event_file_project_id` (`ProjectID`),
  KEY `physiological_event_file_bids_info_id_fk_idx` (`BidsInfoID`),
  CONSTRAINT `FK_event_file_type` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`),
  CONSTRAINT `FK_physio_file_ID` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`),
  CONSTRAINT `FK_physiological_event_file_project_id` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`),
  CONSTRAINT `physiological_event_file_bids_info_id_fk` FOREIGN KEY (`BidsInfoID`) REFERENCES `bids_file` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_event_parameter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_event_parameter` (
  `EventParameterID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `EventFileID` int(10) unsigned NOT NULL,
  `ParameterName` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL,
  `LongName` varchar(255) DEFAULT NULL,
  `Units` varchar(50) DEFAULT NULL,
  `isCategorical` enum('Y','N') DEFAULT NULL,
  `HED` text DEFAULT NULL,
  PRIMARY KEY (`EventParameterID`),
  KEY `FK_event_file_ID` (`EventFileID`),
  CONSTRAINT `FK_event_file_ID` FOREIGN KEY (`EventFileID`) REFERENCES `physiological_event_file` (`EventFileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_event_parameter_category_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_event_parameter_category_level` (
  `CategoricalLevelID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `EventParameterID` int(10) unsigned NOT NULL,
  `LevelName` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL,
  `HED` text DEFAULT NULL,
  PRIMARY KEY (`CategoricalLevelID`),
  KEY `FK_event_param_ID` (`EventParameterID`),
  CONSTRAINT `FK_event_param_ID` FOREIGN KEY (`EventParameterID`) REFERENCES `physiological_event_parameter` (`EventParameterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_file` (
  `PhysiologicalFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalModalityID` int(5) unsigned DEFAULT NULL,
  `PhysiologicalOutputTypeID` int(5) unsigned NOT NULL,
  `SessionID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `FileType` varchar(12) DEFAULT NULL,
  `AcquisitionTime` datetime DEFAULT NULL,
  `InsertedByUser` varchar(50) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  `Index` int(5) DEFAULT NULL,
  `ParentID` int(10) unsigned DEFAULT NULL,
  `BidsInfoID` int(10) unsigned DEFAULT NULL,
  `HeadShapeFileID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalFileID`),
  KEY `FK_session_ID` (`SessionID`),
  KEY `FK_ImagingFileTypes_type` (`FileType`),
  KEY `FK_phys_modality_ModID` (`PhysiologicalModalityID`),
  KEY `FK_phys_output_type_TypeID` (`PhysiologicalOutputTypeID`),
  KEY `FK_ParentID` (`ParentID`),
  KEY `physiological_file_bids_info_id_fk_idx` (`BidsInfoID`),
  KEY `physiological_file_head_shape_file_id_fk_idx` (`HeadShapeFileID`),
  CONSTRAINT `FK_ImagingFileTypes_type` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`),
  CONSTRAINT `FK_ParentID` FOREIGN KEY (`ParentID`) REFERENCES `physiological_file` (`PhysiologicalFileID`),
  CONSTRAINT `FK_phys_modality_ModID` FOREIGN KEY (`PhysiologicalModalityID`) REFERENCES `physiological_modality` (`PhysiologicalModalityID`),
  CONSTRAINT `FK_phys_output_type_TypeID` FOREIGN KEY (`PhysiologicalOutputTypeID`) REFERENCES `physiological_output_type` (`PhysiologicalOutputTypeID`),
  CONSTRAINT `FK_session_ID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`),
  CONSTRAINT `physiological_file_bids_info_id_fk` FOREIGN KEY (`BidsInfoID`) REFERENCES `bids_file` (`ID`) ON DELETE SET NULL,
  CONSTRAINT `physiological_file_head_shape_file_id_fk` FOREIGN KEY (`HeadShapeFileID`) REFERENCES `meg_ctf_head_shape_file` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_modality`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_modality` (
  `PhysiologicalModalityID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalModality` varchar(50) NOT NULL,
  PRIMARY KEY (`PhysiologicalModalityID`),
  UNIQUE KEY `PhysiologicalModality` (`PhysiologicalModality`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_output_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_output_type` (
  `PhysiologicalOutputTypeID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `OutputTypeName` varchar(20) NOT NULL,
  `OutputTypeDescription` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalOutputTypeID`),
  UNIQUE KEY `OutputTypeName` (`OutputTypeName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_parameter_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_parameter_file` (
  `PhysiologicalParameterFileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned DEFAULT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `ParameterTypeID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `Value` text DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalParameterFileID`),
  KEY `FK_phys_file_FileID` (`PhysiologicalFileID`),
  KEY `FK_param_type_ParamTypeID` (`ParameterTypeID`),
  KEY `FK_physiological_parameter_file_project_id` (`ProjectID`),
  CONSTRAINT `FK_param_type_ParamTypeID` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`),
  CONSTRAINT `FK_phys_file_FileID` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE,
  CONSTRAINT `FK_physiological_parameter_file_project_id` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_split_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_split_file` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Index` int(5) NOT NULL,
  `ArchiveID` int(10) unsigned NOT NULL,
  `FileType` varchar(12) DEFAULT NULL,
  `FilePath` varchar(255) NOT NULL,
  `Duration` decimal(10,3) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_ArchiveID` (`ArchiveID`),
  KEY `FK_ImagingFileTypes` (`FileType`),
  CONSTRAINT `FK_ArchiveID` FOREIGN KEY (`ArchiveID`) REFERENCES `physiological_file` (`PhysiologicalFileID`),
  CONSTRAINT `FK_ImagingFileTypes` FOREIGN KEY (`FileType`) REFERENCES `ImagingFileTypes` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_status_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_status_type` (
  `PhysiologicalStatusTypeID` int(5) unsigned NOT NULL AUTO_INCREMENT,
  `ChannelStatus` varchar(10) NOT NULL,
  PRIMARY KEY (`PhysiologicalStatusTypeID`),
  UNIQUE KEY `ChannelStatus` (`ChannelStatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_task_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_task_event` (
  `PhysiologicalTaskEventID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `EventFileID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `Onset` decimal(11,6) NOT NULL,
  `Duration` decimal(11,6) NOT NULL,
  `EventCode` int(10) DEFAULT NULL,
  `EventValue` varchar(255) DEFAULT NULL,
  `EventSample` int(10) DEFAULT NULL,
  `EventType` varchar(50) DEFAULT NULL,
  `TrialType` varchar(255) DEFAULT NULL,
  `ResponseTime` decimal(11,6) DEFAULT NULL,
  `Channel` text DEFAULT NULL,
  PRIMARY KEY (`PhysiologicalTaskEventID`),
  KEY `FK_phys_file_FileID_4` (`PhysiologicalFileID`),
  KEY `FK_event_file` (`EventFileID`),
  KEY `idx_pte_EventValue` (`EventValue`),
  KEY `idx_pte_TrialType` (`TrialType`),
  CONSTRAINT `FK_event_file` FOREIGN KEY (`EventFileID`) REFERENCES `physiological_event_file` (`EventFileID`),
  CONSTRAINT `FK_phys_file_FileID_4` FOREIGN KEY (`PhysiologicalFileID`) REFERENCES `physiological_file` (`PhysiologicalFileID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_task_event_hed_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_task_event_hed_rel` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalTaskEventID` int(10) unsigned NOT NULL,
  `HEDTagID` int(10) unsigned DEFAULT NULL,
  `TagValue` text DEFAULT NULL,
  `HasPairing` tinyint(1) DEFAULT 0,
  `PairRelID` int(10) unsigned DEFAULT NULL,
  `AdditionalMembers` int(10) unsigned DEFAULT 0,
  `TaggedBy` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_physiological_task_event_hed_rel_pair` (`PairRelID`),
  KEY `FK_physiological_task_event_hed_rel_2` (`HEDTagID`),
  KEY `FK_physiological_task_event_hed_rel_1` (`PhysiologicalTaskEventID`),
  KEY `FK_pte_tagged_by_user` (`TaggedBy`),
  CONSTRAINT `FK_physiological_task_event_hed_rel_1` FOREIGN KEY (`PhysiologicalTaskEventID`) REFERENCES `physiological_task_event` (`PhysiologicalTaskEventID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_physiological_task_event_hed_rel_2` FOREIGN KEY (`HEDTagID`) REFERENCES `hed_schema_nodes` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_physiological_task_event_hed_rel_pair` FOREIGN KEY (`PairRelID`) REFERENCES `physiological_task_event_hed_rel` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_pte_tagged_by_user` FOREIGN KEY (`TaggedBy`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_task_event_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_task_event_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalTaskEventID` int(10) unsigned NOT NULL,
  `PhysiologicalFileID` int(10) unsigned NOT NULL,
  `EventFileID` int(10) unsigned NOT NULL,
  `InsertTime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Onset` decimal(11,6) DEFAULT NULL,
  `Duration` decimal(11,6) DEFAULT NULL,
  `Channel` text DEFAULT NULL,
  `EventCode` int(10) DEFAULT NULL,
  `EventValue` varchar(255) DEFAULT NULL,
  `EventSample` decimal(11,6) DEFAULT NULL,
  `EventType` varchar(50) DEFAULT NULL,
  `TrialType` varchar(255) DEFAULT NULL,
  `ResponseTime` time DEFAULT NULL,
  `ModifiedBy` int(10) unsigned DEFAULT NULL,
  `ModificationType` enum('insert','update','delete') NOT NULL,
  `ModifiedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `FK_physiological_task_event_modified_by_history` (`ModifiedBy`),
  CONSTRAINT `FK_physiological_task_event_modified_by_history` FOREIGN KEY (`ModifiedBy`) REFERENCES `users` (`ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `physiological_task_event_opt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physiological_task_event_opt` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PhysiologicalTaskEventID` int(10) unsigned NOT NULL,
  `PropertyName` varchar(50) NOT NULL,
  `PropertyValue` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_event_task_opt` (`PhysiologicalTaskEventID`),
  CONSTRAINT `FK_event_task_opt` FOREIGN KEY (`PhysiologicalTaskEventID`) REFERENCES `physiological_task_event` (`PhysiologicalTaskEventID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `pi_data_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pi_data_requests` (
  `DataRequestID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` int(10) unsigned NOT NULL,
  `RequestType` enum('data_contribution','idaa_controlled_access','single_controlled_access') NOT NULL,
  `CenterID` int(10) unsigned DEFAULT NULL,
  `ProjectID` int(10) unsigned DEFAULT NULL,
  `RequestStatus` enum('pending','approved','denied','changes_requested') NOT NULL DEFAULT 'pending',
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`DataRequestID`),
  KEY `FK_data_requests_UserID` (`UserID`),
  KEY `FK_data_requests_CenterID` (`CenterID`),
  KEY `FK_data_requests_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_data_requests_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_data_requests_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_data_requests_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `pi_request_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pi_request_reviews` (
  `RequestReviewID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `DataRequestID` int(10) unsigned NOT NULL,
  `ReviewedBy` int(10) unsigned NOT NULL,
  `ReviewResult` enum('approved','denied','changes_requested') NOT NULL,
  `ReviewMessage` text DEFAULT '',
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`RequestReviewID`),
  KEY `FK_request_reviews_DataRequestID` (`DataRequestID`),
  KEY `FK_data_requests_ReviewedBy` (`ReviewedBy`),
  CONSTRAINT `FK_data_requests_ReviewedBy` FOREIGN KEY (`ReviewedBy`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_request_reviews_DataRequestID` FOREIGN KEY (`DataRequestID`) REFERENCES `pi_data_requests` (`DataRequestID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `point_3d`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `point_3d` (
  `Point3DID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `X` double DEFAULT NULL,
  `Y` double DEFAULT NULL,
  `Z` double DEFAULT NULL,
  PRIMARY KEY (`Point3DID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Project` (
  `ProjectID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Alias` char(4) NOT NULL,
  `recruitmentTarget` int(6) DEFAULT NULL,
  `GUIDRequired` tinyint(1) DEFAULT 0,
  `PIIStorage` varchar(255) DEFAULT NULL,
  `ImagingCreateVisitLabel` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`ProjectID`),
  UNIQUE KEY `u_ProjectName` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Project_affiliation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Project_affiliation` (
  `Name` varchar(255) NOT NULL,
  `Affiliation` enum('CBIG','ARCHIMEDES') DEFAULT NULL,
  PRIMARY KEY (`Name`),
  CONSTRAINT `FK_project_affiliation_name` FOREIGN KEY (`Name`) REFERENCES `Project` (`Name`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_cohort_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_cohort_rel` (
  `ProjectCohortRelID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectID` int(10) unsigned NOT NULL,
  `CohortID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ProjectCohortRelID`),
  UNIQUE KEY `UK_project_subproject_rel_ProjectID_SubprojectID` (`ProjectID`,`CohortID`),
  KEY `FK_project_subproject_rel_SubprojectID` (`CohortID`),
  CONSTRAINT `FK_project_subproject_rel_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE,
  CONSTRAINT `FK_project_subproject_rel_SubprojectID` FOREIGN KEY (`CohortID`) REFERENCES `cohort` (`CohortID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Project_data_release`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Project_data_release` (
  `ProjectID` int(10) unsigned NOT NULL,
  `TargetForRelease` enum('yes','no') NOT NULL DEFAULT 'yes',
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ProjectID`,`TargetForRelease`),
  UNIQUE KEY `ProjectID_UNIQUE` (`ProjectID`),
  CONSTRAINT `Project_data_release_ibfk_1` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Project_external`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Project_external` (
  `ProjectExternalID` int(4) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ProjectExternalID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_requests` (
  `ProjectRequestID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` int(10) unsigned NOT NULL,
  `ProjectName` varchar(255) NOT NULL,
  `ApprovalStatus` enum('pending','in_review','changes_requested','approved','rejected','full_approval') NOT NULL DEFAULT 'pending',
  `PassedInitialApproval` tinyint(1) DEFAULT 0,
  `ApprovalChangeDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `RequestIdentifier` varchar(8) NOT NULL DEFAULT substr(uuid(),1,8),
  `ApprovedProjectID` int(10) unsigned DEFAULT NULL,
  `EviDataEnabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ProjectRequestID`),
  KEY `FK_project_requests_UserID` (`UserID`),
  KEY `fk_project_requests_project_id` (`ApprovedProjectID`),
  CONSTRAINT `FK_project_requests_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_project_requests_project_id` FOREIGN KEY (`ApprovedProjectID`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_request_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_request_data` (
  `ProjectRequestDataID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectRequestID` int(10) unsigned NOT NULL,
  `FieldID` int(10) unsigned NOT NULL,
  `Value` text NOT NULL,
  `LastUpdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ProjectRequestDataID`),
  UNIQUE KEY `project_request_data_unique_key` (`ProjectRequestID`,`FieldID`),
  KEY `FK_project_request_data_FieldID` (`FieldID`),
  CONSTRAINT `FK_project_request_data_FieldID` FOREIGN KEY (`FieldID`) REFERENCES `project_request_fields` (`FieldID`) ON UPDATE CASCADE,
  CONSTRAINT `FK_project_request_data_ProjectRequestID` FOREIGN KEY (`ProjectRequestID`) REFERENCES `project_requests` (`ProjectRequestID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_request_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_request_feedback` (
  `ProjectRequestFeedbackID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectRequestID` int(10) unsigned NOT NULL,
  `ReviewerID` int(10) unsigned NOT NULL,
  `FeedbackText` text NOT NULL,
  `InsertDate` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ProjectRequestFeedbackID`),
  KEY `FK_project_request_feedback_UserID` (`ReviewerID`),
  CONSTRAINT `FK_project_request_feedback_UserID` FOREIGN KEY (`ReviewerID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_request_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_request_fields` (
  `FieldID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Category` enum('projectInformation','behavioural','imaging','biospecimen','omics','wearables','electrophysiology','otherMeasurements','dataModalities') NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Type` enum('single','multi','text','number','list') NOT NULL,
  `Options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '{}' CHECK (json_valid(`Options`)),
  `Required` tinyint(1) NOT NULL DEFAULT 1,
  `ConditionalParent` int(10) unsigned DEFAULT NULL,
  `ConditionalParentValue` varchar(255) DEFAULT '*',
  PRIMARY KEY (`FieldID`),
  UNIQUE KEY `project_request_fields` (`Category`,`Name`),
  KEY `project_request_fields_parent_id` (`ConditionalParent`),
  CONSTRAINT `project_request_fields_parent_id` FOREIGN KEY (`ConditionalParent`) REFERENCES `project_request_fields` (`FieldID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `project_request_uploads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_request_uploads` (
  `ProjectRequestUploadID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ProjectRequestID` int(10) unsigned NOT NULL,
  `FileType` enum('projectStudyProtocolFile','dataContributionForm') NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  `UploadDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `FileName` varchar(255) NOT NULL,
  PRIMARY KEY (`ProjectRequestUploadID`),
  KEY `FK_project_request_upload_ProjectRequestID` (`ProjectRequestID`),
  CONSTRAINT `FK_project_request_upload_ProjectRequestID` FOREIGN KEY (`ProjectRequestID`) REFERENCES `project_requests` (`ProjectRequestID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `psc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `psc` (
  `CenterID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(150) NOT NULL DEFAULT '',
  `PSCArea` varchar(150) DEFAULT NULL,
  `Address` varchar(150) DEFAULT NULL,
  `City` varchar(150) DEFAULT NULL,
  `StateID` tinyint(2) unsigned DEFAULT NULL,
  `ZIP` varchar(12) DEFAULT NULL,
  `Phone1` varchar(12) DEFAULT NULL,
  `Phone2` varchar(12) DEFAULT NULL,
  `Contact1` varchar(150) DEFAULT NULL,
  `Contact2` varchar(150) DEFAULT NULL,
  `Alias` char(4) NOT NULL DEFAULT '',
  `MRI_alias` varchar(4) NOT NULL DEFAULT '',
  `Account` varchar(8) DEFAULT NULL,
  `Study_site` enum('N','Y') DEFAULT 'Y',
  PRIMARY KEY (`CenterID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `psc_dca_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `psc_dca_rel` (
  `CenterName` varchar(150) NOT NULL,
  `Status` enum('None','In Progress','Complete') NOT NULL DEFAULT 'None',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CenterName`),
  CONSTRAINT `fk_psc_dca` FOREIGN KEY (`CenterName`) REFERENCES `psc` (`Name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `psc_idaa_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `psc_idaa_rel` (
  `CenterName` varchar(150) NOT NULL,
  `Status` enum('None','In Progress','Complete') NOT NULL DEFAULT 'None',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`CenterName`),
  CONSTRAINT `fk_psc_idaa` FOREIGN KEY (`CenterName`) REFERENCES `psc` (`Name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication` (
  `PublicationID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PublicationStatusID` int(2) unsigned NOT NULL DEFAULT 1,
  `LeadInvestigatorID` int(10) unsigned NOT NULL,
  `UserID` int(10) unsigned NOT NULL,
  `RatedBy` int(10) unsigned DEFAULT NULL,
  `DateProposed` date NOT NULL,
  `DateRated` date DEFAULT NULL,
  `Title` varchar(255) NOT NULL,
  `RejectedReason` varchar(255) DEFAULT NULL,
  `Description` text NOT NULL,
  `journal` varchar(255) DEFAULT NULL,
  `doi` text DEFAULT NULL,
  `datePublication` date DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `publishingStatus` enum('In Progress','Published') DEFAULT NULL,
  `project` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`PublicationID`),
  UNIQUE KEY `UK_publication_Title` (`Title`),
  KEY `FK_publication_UserID` (`UserID`),
  KEY `FK_publication_RatedBy` (`RatedBy`),
  KEY `FK_publication_PublicationStatusID` (`PublicationStatusID`),
  KEY `FK_publication_LeadInvestigatorID` (`LeadInvestigatorID`),
  KEY `FK_publication_project` (`project`),
  CONSTRAINT `FK_publication_LeadInvestigatorID` FOREIGN KEY (`LeadInvestigatorID`) REFERENCES `publication_collaborator` (`PublicationCollaboratorID`),
  CONSTRAINT `FK_publication_PublicationStatusID` FOREIGN KEY (`PublicationStatusID`) REFERENCES `publication_status` (`PublicationStatusID`),
  CONSTRAINT `FK_publication_RatedBy` FOREIGN KEY (`RatedBy`) REFERENCES `users` (`ID`),
  CONSTRAINT `FK_publication_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`),
  CONSTRAINT `FK_publication_project` FOREIGN KEY (`project`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_collaborator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_collaborator` (
  `PublicationCollaboratorID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PublicationCollaboratorID`),
  UNIQUE KEY `UK_publication_collaborator_Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_collaborator_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_collaborator_rel` (
  `PublicationID` int(10) unsigned NOT NULL,
  `PublicationCollaboratorID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PublicationID`,`PublicationCollaboratorID`),
  KEY `FK_publication_collaborator_rel_PublicationCollaboratorID` (`PublicationCollaboratorID`),
  CONSTRAINT `FK_publication_collaborator_rel_PublicationCollaboratorID` FOREIGN KEY (`PublicationCollaboratorID`) REFERENCES `publication_collaborator` (`PublicationCollaboratorID`),
  CONSTRAINT `FK_publication_collaborator_rel_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_keyword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_keyword` (
  `PublicationKeywordID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`PublicationKeywordID`),
  UNIQUE KEY `UK_publication_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_keyword_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_keyword_rel` (
  `PublicationID` int(10) unsigned NOT NULL,
  `PublicationKeywordID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PublicationID`,`PublicationKeywordID`),
  KEY `FK_publication_keyword_PublicationKeywordID` (`PublicationKeywordID`),
  CONSTRAINT `FK_publication_keyword_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`),
  CONSTRAINT `FK_publication_keyword_PublicationKeywordID` FOREIGN KEY (`PublicationKeywordID`) REFERENCES `publication_keyword` (`PublicationKeywordID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_parameter_type_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_parameter_type_rel` (
  `PublicationID` int(10) unsigned NOT NULL,
  `ParameterTypeID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PublicationID`,`ParameterTypeID`),
  KEY `FK_publication_parameter_type_rel_ParameterTypeID` (`ParameterTypeID`),
  CONSTRAINT `FK_publication_parameter_type_rel_ParameterTypeID` FOREIGN KEY (`ParameterTypeID`) REFERENCES `parameter_type` (`ParameterTypeID`),
  CONSTRAINT `FK_publication_parameter_type_rel_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_status` (
  `PublicationStatusID` int(2) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`PublicationStatusID`),
  UNIQUE KEY `UK_publication_status_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_test_names_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_test_names_rel` (
  `PublicationID` int(10) unsigned NOT NULL,
  `TestNameID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PublicationID`,`TestNameID`),
  KEY `FK_publication_test_names_rel_TestNameID` (`TestNameID`),
  CONSTRAINT `FK_publication_test_names_rel_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`),
  CONSTRAINT `FK_publication_test_names_rel_TestNameID` FOREIGN KEY (`TestNameID`) REFERENCES `test_names` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_upload` (
  `PublicationUploadID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PublicationID` int(10) unsigned NOT NULL,
  `PublicationUploadTypeID` int(2) unsigned NOT NULL,
  `Filename` varchar(255) NOT NULL,
  `Version` varchar(255) DEFAULT NULL,
  `Citation` text DEFAULT NULL,
  PRIMARY KEY (`PublicationUploadID`),
  UNIQUE KEY `UK_publication_upload_Filename` (`Filename`),
  KEY `FK_publication_upload_PublicationID` (`PublicationID`),
  KEY `FK_publication_upload_PublicationUploadTypeID` (`PublicationUploadTypeID`),
  CONSTRAINT `FK_publication_upload_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`),
  CONSTRAINT `FK_publication_upload_PublicationUploadTypeID` FOREIGN KEY (`PublicationUploadTypeID`) REFERENCES `publication_upload_type` (`PublicationUploadTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_upload_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_upload_type` (
  `PublicationUploadTypeID` int(2) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`PublicationUploadTypeID`),
  UNIQUE KEY `UK_publication_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publication_users_edit_perm_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_users_edit_perm_rel` (
  `PublicationID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`PublicationID`,`UserID`),
  KEY `FK_publication_users_edit_perm_rel_PublicationID` (`PublicationID`),
  KEY `FK_publication_users_edit_perm_rel_UserID` (`UserID`),
  CONSTRAINT `FK_publication_users_edit_perm_rel_PublicationID` FOREIGN KEY (`PublicationID`) REFERENCES `publication` (`PublicationID`),
  CONSTRAINT `FK_publication_users_edit_perm_rel_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `redcap_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `redcap_notification` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `complete` char(1) NOT NULL,
  `project_id` varchar(50) NOT NULL,
  `record` varchar(20) NOT NULL COMMENT 'PSCID',
  `redcap_event_name` varchar(50) NOT NULL COMMENT 'Visit_label',
  `instrument` varchar(150) NOT NULL COMMENT 'Test_name',
  `username` varchar(100) NOT NULL,
  `redcap_url` varchar(255) NOT NULL,
  `project_url` varchar(255) NOT NULL,
  `received_dt` datetime NOT NULL,
  `handled_dt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `i_redcap_notif_received_dt` (`received_dt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sent_mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sent_mail` (
  `SentMailID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `To` varchar(255) NOT NULL,
  `Template` varchar(255) NOT NULL,
  `TemplateData` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`TemplateData`)),
  `ReplyTo` varchar(255) NOT NULL,
  `From` varchar(255) NOT NULL,
  `Cc` varchar(255) NOT NULL,
  `Bcc` varchar(255) NOT NULL,
  `Type` varchar(255) NOT NULL,
  `Successful` tinyint(1) NOT NULL,
  `InsertTime` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`SentMailID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `server_processes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `server_processes` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `pid` int(11) unsigned NOT NULL,
  `type` enum('mri_upload','parse_instrument_data') DEFAULT NULL,
  `stdout_file` varchar(255) DEFAULT NULL,
  `stderr_file` varchar(255) DEFAULT NULL,
  `exit_code_file` varchar(255) DEFAULT NULL,
  `exit_code` varchar(255) DEFAULT NULL,
  `userid` varchar(255) NOT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `exit_text` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_task_1` (`userid`),
  CONSTRAINT `FK_task_1` FOREIGN KEY (`userid`) REFERENCES `users` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `CenterID` int(10) unsigned NOT NULL,
  `VisitNo` smallint(5) unsigned DEFAULT NULL,
  `Visit_label` varchar(255) NOT NULL,
  `CohortID` int(10) unsigned DEFAULT NULL,
  `Submitted` enum('Y','N') NOT NULL DEFAULT 'N',
  `Current_stage` enum('Not Started','Screening','Visit','Approval','Subject','Recycling Bin') NOT NULL DEFAULT 'Not Started',
  `Date_stage_change` date DEFAULT NULL,
  `Screening` enum('Pass','Failure','Withdrawal','In Progress') DEFAULT NULL,
  `Date_screening` date DEFAULT NULL,
  `Visit` enum('Pass','Failure','Withdrawal','In Progress') DEFAULT NULL,
  `Date_visit` date DEFAULT NULL,
  `Date_status_change` date DEFAULT NULL,
  `Approval` enum('In Progress','Pass','Failure') DEFAULT NULL,
  `Date_approval` date DEFAULT NULL,
  `Active` enum('Y','N') NOT NULL DEFAULT 'Y',
  `Date_active` date DEFAULT NULL,
  `RegisteredBy` varchar(255) DEFAULT NULL,
  `UserID` varchar(255) NOT NULL DEFAULT '',
  `Date_registered` date DEFAULT NULL,
  `Testdate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Hardcopy_request` enum('-','N','Y') NOT NULL DEFAULT '-',
  `BVLQCStatus` enum('Complete') DEFAULT NULL,
  `BVLQCType` enum('Visual','Hardcopy') DEFAULT NULL,
  `BVLQCExclusion` enum('Excluded','Not Excluded') DEFAULT NULL,
  `QCd` enum('Visual','Hardcopy') DEFAULT NULL,
  `Scan_done` enum('N','Y') DEFAULT NULL,
  `MRIQCStatus` enum('','Pass','Fail') NOT NULL DEFAULT '',
  `MRIQCPending` enum('Y','N') NOT NULL DEFAULT 'N',
  `MRIQCFirstChangeTime` datetime DEFAULT NULL,
  `MRIQCLastChangeTime` datetime DEFAULT NULL,
  `MRICaveat` enum('true','false') NOT NULL DEFAULT 'false',
  `ProjectID` int(10) unsigned NOT NULL,
  `languageID` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `session_candVisit` (`CandID`,`VisitNo`),
  KEY `FK_session_2` (`CenterID`),
  KEY `SessionSubproject` (`CohortID`),
  KEY `SessionActive` (`Active`),
  KEY `FK_session_4` (`languageID`),
  KEY `FK_session_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_session_1` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`),
  CONSTRAINT `FK_session_2` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_session_3` FOREIGN KEY (`CohortID`) REFERENCES `cohort` (`CohortID`),
  CONSTRAINT `FK_session_4` FOREIGN KEY (`languageID`) REFERENCES `language` (`language_id`),
  CONSTRAINT `FK_session_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Table holding session information';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `session_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_status` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `SessionID` int(10) unsigned NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `session_status_index` (`SessionID`,`Name`),
  CONSTRAINT `fk_session_status_1` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Used if SupplementalSessionStatus configSettings is true';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sex` (
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Stores sex options available for candidates in LORIS';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `shipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment` (
  `ShipmentID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Barcode` varchar(50) NOT NULL,
  `ShipmentTypeID` int(10) unsigned NOT NULL,
  `DestinationCenterID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`ShipmentID`),
  UNIQUE KEY `UK_shipment_Barcode` (`Barcode`),
  KEY `FK_shipment_ShipmentTypeID` (`ShipmentTypeID`),
  KEY `FK_shipment_DestinationCentrID` (`DestinationCenterID`),
  CONSTRAINT `FK_shipment_DestinationCentrID` FOREIGN KEY (`DestinationCenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_shipment_ShipmentTypeID` FOREIGN KEY (`ShipmentTypeID`) REFERENCES `shipment_type` (`ShipmentTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `shipment_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_log` (
  `ShipmentID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  `StatusID` int(10) unsigned NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `UserID` int(10) unsigned NOT NULL,
  `Temperature` decimal(5,2) NOT NULL,
  `DateTimeCreate` datetime NOT NULL DEFAULT current_timestamp(),
  `DateTimeUpdate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Comments` varchar(500) DEFAULT NULL,
  UNIQUE KEY `UK_shipment_log_ShipmentID_StatusID` (`ShipmentID`,`CenterID`,`StatusID`),
  KEY `FK_shipment_log_CenterID` (`CenterID`),
  KEY `FK_shipment_log_StatusID` (`StatusID`),
  KEY `FK_shipment_log_UserID` (`UserID`),
  CONSTRAINT `FK_shipment_log_CenterID` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`),
  CONSTRAINT `FK_shipment_log_StatusID` FOREIGN KEY (`StatusID`) REFERENCES `shipment_status` (`StatusID`),
  CONSTRAINT `FK_shipment_log_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `shipment_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_status` (
  `StatusID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`StatusID`),
  UNIQUE KEY `UK_shipment_status_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `shipment_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_type` (
  `ShipmentTypeID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Label` varchar(255) NOT NULL,
  PRIMARY KEY (`ShipmentTypeID`),
  UNIQUE KEY `UK_shipment_type_Label` (`Label`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `SNP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SNP` (
  `SNPID` bigint(20) NOT NULL AUTO_INCREMENT,
  `rsID` varchar(20) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `SNPExternalName` varchar(255) DEFAULT NULL,
  `SNPExternalSource` varchar(255) DEFAULT NULL,
  `ReferenceBase` enum('A','C','T','G') DEFAULT NULL,
  `MinorAllele` enum('A','C','T','G') DEFAULT NULL,
  `Markers` varchar(255) DEFAULT NULL,
  `FunctionPrediction` enum('exonic','ncRNAexonic','splicing','UTR3','UTR5') DEFAULT NULL,
  `Damaging` enum('D','NA') DEFAULT NULL,
  `ExonicFunction` enum('nonsynonymous','unknown') DEFAULT NULL,
  `Chromosome` varchar(255) DEFAULT NULL,
  `Strand` varchar(255) DEFAULT NULL,
  `EndLoc` int(11) DEFAULT NULL,
  `StartLoc` int(11) DEFAULT NULL,
  `Symbol` varchar(255) DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `NCBIID` varchar(255) DEFAULT NULL,
  `OfficialSymbol` varchar(255) DEFAULT NULL,
  `OfficialName` text DEFAULT NULL,
  PRIMARY KEY (`SNPID`),
  UNIQUE KEY `uniq_snp` (`rsID`,`SNPExternalSource`),
  KEY `index3` (`Chromosome`,`StartLoc`,`EndLoc`,`Strand`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `SNP_candidate_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SNP_candidate_rel` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `SNPID` bigint(20) NOT NULL DEFAULT 0,
  `CandID` int(6) NOT NULL DEFAULT 0,
  `AlleleA` enum('A','C','T','G') DEFAULT NULL,
  `AlleleB` enum('A','C','T','G') DEFAULT NULL,
  `ArrayReport` enum('Normal','Uncertain','Pending') DEFAULT NULL,
  `ArrayReportDetail` varchar(255) DEFAULT NULL,
  `ValidationMethod` varchar(50) DEFAULT NULL,
  `Validated` enum('0','1') DEFAULT NULL,
  `GenotypeQuality` int(4) DEFAULT NULL,
  `PlatformID` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_SNP_candidate_rel_2` (`CandID`),
  KEY `fk_SNP_candidate_rel_1_idx` (`SNPID`),
  CONSTRAINT `fk_SNP_candidate_rel_1` FOREIGN KEY (`SNPID`) REFERENCES `SNP` (`SNPID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_SNP_candidate_rel_2` FOREIGN KEY (`CandID`) REFERENCES `candidate` (`CandID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `StatisticsTabs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `StatisticsTabs` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ModuleName` varchar(255) NOT NULL,
  `SubModuleName` varchar(255) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `OrderNo` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Stores list of tabs for the statistics module';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tarchive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarchive` (
  `StudyInstanceUID` varchar(255) NOT NULL,
  `PatientID` varchar(255) NOT NULL DEFAULT '',
  `PatientName` varchar(255) NOT NULL DEFAULT '',
  `PatientDoB` date DEFAULT NULL,
  `PatientSex` varchar(255) DEFAULT NULL,
  `InstitutionName` varchar(255) DEFAULT NULL,
  `LastUpdate` datetime DEFAULT NULL,
  `DateAcquired` date DEFAULT NULL,
  `DateFirstArchived` datetime DEFAULT NULL,
  `DateLastArchived` datetime DEFAULT NULL,
  `AcquisitionCount` int(11) NOT NULL DEFAULT 0,
  `NonDicomFileCount` int(11) NOT NULL DEFAULT 0,
  `DicomFileCount` int(11) NOT NULL DEFAULT 0,
  `md5sumDicomOnly` varchar(255) NOT NULL,
  `md5sumArchive` varchar(255) NOT NULL,
  `CreatingUser` varchar(255) NOT NULL,
  `SourceLocation` varchar(255) NOT NULL,
  `ArchiveLocation` varchar(255) NOT NULL,
  `ScannerManufacturer` varchar(255) DEFAULT NULL,
  `ScannerModel` varchar(255) DEFAULT NULL,
  `ScannerSerialNumber` varchar(255) DEFAULT NULL,
  `ScannerSoftwareVersion` varchar(255) DEFAULT NULL,
  `SessionID` int(10) unsigned DEFAULT NULL,
  `CreateInfo` text DEFAULT NULL,
  `TarchiveID` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`TarchiveID`),
  KEY `SessionID` (`SessionID`),
  CONSTRAINT `FK_tarchive_sessionID` FOREIGN KEY (`SessionID`) REFERENCES `session` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tarchive_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarchive_files` (
  `TarchiveFileID` int(11) NOT NULL AUTO_INCREMENT,
  `TarchiveID` int(11) NOT NULL DEFAULT 0,
  `TarchiveSeriesID` int(11) DEFAULT NULL,
  `SeriesNumber` int(11) DEFAULT NULL,
  `FileNumber` int(11) DEFAULT NULL,
  `EchoNumber` int(11) DEFAULT NULL,
  `SeriesDescription` varchar(255) DEFAULT NULL,
  `Md5Sum` varchar(255) NOT NULL,
  `FileName` varchar(255) NOT NULL,
  PRIMARY KEY (`TarchiveFileID`),
  KEY `TarchiveID` (`TarchiveID`),
  KEY `TarchiveSeriesID` (`TarchiveSeriesID`),
  CONSTRAINT `tarchive_files_TarchiveSeriesID_fk` FOREIGN KEY (`TarchiveSeriesID`) REFERENCES `tarchive_series` (`TarchiveSeriesID`),
  CONSTRAINT `tarchive_files_ibfk_1` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tarchive_series`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarchive_series` (
  `TarchiveSeriesID` int(11) NOT NULL AUTO_INCREMENT,
  `TarchiveID` int(11) NOT NULL DEFAULT 0,
  `SeriesNumber` int(11) NOT NULL DEFAULT 0,
  `SeriesDescription` varchar(255) DEFAULT NULL,
  `SequenceName` varchar(255) DEFAULT NULL,
  `EchoTime` double DEFAULT NULL,
  `RepetitionTime` double DEFAULT NULL,
  `InversionTime` double DEFAULT NULL,
  `SliceThickness` double DEFAULT NULL,
  `PhaseEncoding` varchar(255) DEFAULT NULL,
  `NumberOfFiles` int(11) NOT NULL DEFAULT 0,
  `SeriesUID` varchar(255) DEFAULT NULL,
  `Modality` enum('MR','PT') DEFAULT NULL,
  PRIMARY KEY (`TarchiveSeriesID`),
  KEY `TarchiveID` (`TarchiveID`),
  CONSTRAINT `tarchive_series_ibfk_1` FOREIGN KEY (`TarchiveID`) REFERENCES `tarchive` (`TarchiveID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `testnames_permissions_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testnames_permissions_rel` (
  `TestID` int(10) unsigned NOT NULL,
  `permID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`TestID`,`permID`),
  KEY `FK_testnames_permissions_rel_perm` (`permID`),
  CONSTRAINT `FK_testnames_permissions_rel_perm` FOREIGN KEY (`permID`) REFERENCES `permissions` (`permID`),
  CONSTRAINT `FK_testnames_permissions_rel_test` FOREIGN KEY (`TestID`) REFERENCES `test_names` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `test_battery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_battery` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Test_name` varchar(255) NOT NULL DEFAULT '',
  `AgeMinDays` int(10) unsigned DEFAULT NULL,
  `AgeMaxDays` int(10) unsigned DEFAULT NULL,
  `Active` enum('Y','N') NOT NULL DEFAULT 'Y',
  `Stage` varchar(255) DEFAULT NULL,
  `CohortID` int(10) unsigned DEFAULT NULL,
  `Visit_label` varchar(255) DEFAULT NULL,
  `CenterID` int(11) DEFAULT NULL,
  `firstVisit` enum('Y','N') DEFAULT NULL,
  `instr_order` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `age_test` (`AgeMinDays`,`AgeMaxDays`,`Test_name`),
  KEY `FK_test_battery_1` (`Test_name`),
  CONSTRAINT `FK_test_battery_1` FOREIGN KEY (`Test_name`) REFERENCES `test_names` (`Test_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `test_names`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_names` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Test_name` varchar(255) DEFAULT NULL,
  `Full_name` varchar(255) DEFAULT NULL,
  `Sub_group` int(11) unsigned NOT NULL,
  `IsDirectEntry` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Test_name` (`Test_name`),
  KEY `FK_test_names_1` (`Sub_group`),
  CONSTRAINT `FK_test_names_1` FOREIGN KEY (`Sub_group`) REFERENCES `test_subgroups` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `test_subgroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_subgroups` (
  `ID` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `Subgroup_name` varchar(255) DEFAULT NULL,
  `group_order` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` varchar(255) NOT NULL DEFAULT '',
  `Password` varchar(255) DEFAULT NULL,
  `Real_name` varchar(255) DEFAULT NULL,
  `First_name` varchar(255) DEFAULT NULL,
  `Last_name` varchar(255) DEFAULT NULL,
  `Degree` varchar(255) DEFAULT NULL,
  `Position_title` varchar(255) DEFAULT NULL,
  `Institution` varchar(255) DEFAULT NULL,
  `Department` varchar(255) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `City` varchar(255) DEFAULT NULL,
  `State` varchar(255) DEFAULT NULL,
  `Zip_code` varchar(255) DEFAULT NULL,
  `Country` varchar(255) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Fax` varchar(255) DEFAULT NULL,
  `Email` varchar(255) NOT NULL DEFAULT '',
  `Privilege` tinyint(1) NOT NULL DEFAULT 0,
  `PSCPI` enum('Y','N') NOT NULL DEFAULT 'N',
  `DBAccess` varchar(10) NOT NULL DEFAULT '',
  `Active` enum('Y','N') NOT NULL DEFAULT 'Y',
  `Password_hash` varchar(255) DEFAULT NULL,
  `Pending_approval` enum('Y','N') DEFAULT 'Y',
  `Doc_Repo_Notifications` enum('Y','N') DEFAULT 'N',
  `language_preference` int(10) unsigned DEFAULT NULL,
  `active_from` date DEFAULT NULL,
  `active_to` date DEFAULT NULL,
  `PasswordChangeRequired` tinyint(1) NOT NULL DEFAULT 0,
  `account_request_date` date DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `UserID` (`UserID`),
  KEY `FK_users_2` (`language_preference`),
  CONSTRAINT `FK_users_2` FOREIGN KEY (`language_preference`) REFERENCES `language` (`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users_additional_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_additional_info` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` int(10) unsigned NOT NULL,
  `IsPI` enum('Y','N') DEFAULT 'N',
  `PIBio` varchar(255) DEFAULT NULL,
  `RequestedContributionAccess` enum('Y','N') DEFAULT 'N',
  `RequestedRegisteredAccess` enum('Y','N') DEFAULT 'N',
  `RequestedControlledAccess` enum('Y','N') DEFAULT 'N',
  `ContractPersonName` varchar(255) DEFAULT NULL,
  `ContractPersonInfo` varchar(255) DEFAULT NULL,
  `OtherSiteInfo` varchar(255) DEFAULT NULL,
  `Domain` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `uniq_user` (`UserID`),
  CONSTRAINT `fk_users_additional_info` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users_notifications_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_notifications_rel` (
  `user_id` int(10) unsigned NOT NULL,
  `module_id` int(10) unsigned NOT NULL,
  `service_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`module_id`,`service_id`),
  KEY `FK_notifications_users_rel_1` (`user_id`),
  KEY `FK_notifications_users_rel_2` (`module_id`),
  KEY `FK_notifications_users_rel_3` (`service_id`),
  CONSTRAINT `FK_notifications_users_rel_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`ID`),
  CONSTRAINT `FK_notifications_users_rel_2` FOREIGN KEY (`module_id`) REFERENCES `notification_modules` (`id`),
  CONSTRAINT `FK_notifications_users_rel_3` FOREIGN KEY (`service_id`) REFERENCES `notification_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `user_account_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_account_history` (
  `ID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserID` varchar(255) NOT NULL DEFAULT '',
  `PermID` int(10) unsigned DEFAULT NULL,
  `PermAction` enum('I','D') DEFAULT NULL,
  `ChangeDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `user_login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_login_history` (
  `loginhistoryID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `userID` varchar(255) NOT NULL DEFAULT '',
  `Success` enum('Y','N') NOT NULL DEFAULT 'Y',
  `Failcode` varchar(2) DEFAULT NULL,
  `Fail_detail` varchar(255) DEFAULT NULL,
  `Login_timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `IP_address` varchar(255) DEFAULT NULL,
  `Page_requested` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`loginhistoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `user_perm_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_perm_rel` (
  `userID` int(10) unsigned NOT NULL DEFAULT 0,
  `permID` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`userID`,`permID`),
  KEY `FK_user_perm_rel_2` (`permID`),
  CONSTRAINT `FK_user_perm_rel_1` FOREIGN KEY (`userID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user_perm_rel_2` FOREIGN KEY (`permID`) REFERENCES `permissions` (`permID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `user_project_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_project_rel` (
  `UserID` int(10) unsigned NOT NULL,
  `ProjectID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`UserID`,`ProjectID`),
  KEY `FK_user_project_rel_ProjectID` (`ProjectID`),
  CONSTRAINT `FK_user_project_rel_ProjectID` FOREIGN KEY (`ProjectID`) REFERENCES `Project` (`ProjectID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user_project_rel_UserID` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `user_psc_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_psc_rel` (
  `UserID` int(10) unsigned NOT NULL,
  `CenterID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`UserID`,`CenterID`),
  KEY `FK_user_psc_rel_2` (`CenterID`),
  CONSTRAINT `FK_user_psc_rel_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user_psc_rel_2` FOREIGN KEY (`CenterID`) REFERENCES `psc` (`CenterID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `violations_resolved`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `violations_resolved` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `hash` varchar(255) NOT NULL,
  `ExtID` bigint(20) NOT NULL,
  `TypeTable` varchar(255) DEFAULT NULL,
  `User` varchar(255) DEFAULT NULL,
  `ChangeDate` datetime DEFAULT NULL,
  `Resolved` enum('unresolved','reran','emailed','inserted','rejected','inserted_flag','other') DEFAULT 'unresolved',
  PRIMARY KEY (`ID`),
  KEY `i_violations_resolved_extid_type` (`ExtID`,`TypeTable`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `visit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visit` (
  `VisitID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `VisitName` varchar(100) NOT NULL,
  `VisitLabel` varchar(200) NOT NULL,
  PRIMARY KEY (`VisitID`),
  UNIQUE KEY `UK_visit_name` (`VisitName`),
  UNIQUE KEY `VisitLabel` (`VisitLabel`),
  UNIQUE KEY `VisitLabel_2` (`VisitLabel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `visit_data_release`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visit_data_release` (
  `VisitID` int(10) unsigned NOT NULL,
  `TargetForRelease` enum('yes','no') NOT NULL DEFAULT 'yes',
  `InsertDate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdateDate` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`VisitID`,`TargetForRelease`),
  CONSTRAINT `visit_data_release_fk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `visit_project_cohort_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visit_project_cohort_rel` (
  `VisitProjectCohortRelID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `VisitID` int(10) unsigned NOT NULL,
  `ProjectCohortRelID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`VisitProjectCohortRelID`),
  UNIQUE KEY `UK_visit_project_subproject_rel_VisitID_ProjectSubprojectRelID` (`VisitID`,`ProjectCohortRelID`),
  KEY `FK_visit_project_subproject_rel_ProjectSubprojectRelID` (`ProjectCohortRelID`),
  CONSTRAINT `FK_visit_project_subproject_rel_ProjectSubprojectRelID` FOREIGN KEY (`ProjectCohortRelID`) REFERENCES `project_cohort_rel` (`ProjectCohortRelID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_visit_project_subproject_rel_VisitID` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Visit_Windows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Visit_Windows` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Visit_label` varchar(255) DEFAULT NULL,
  `WindowMinDays` int(11) DEFAULT NULL,
  `WindowMaxDays` int(11) DEFAULT NULL,
  `OptimumMinDays` int(11) DEFAULT NULL,
  `OptimumMaxDays` int(11) DEFAULT NULL,
  `WindowMidpointDays` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

