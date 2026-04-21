CREATE DATABASE  IF NOT EXISTS `carbon_trade_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `carbon_trade_db`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: carbon_trade_db
-- ------------------------------------------------------
-- Server version	9.6.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '8c8c0dbd-13e9-11f1-b399-c8d3fff2d35e:1-295';

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `description` text,
  `logged_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_audit_user` (`user_id`),
  CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,1,'TRADE_COMPLETED','Bought 50 credits at $12.50','2026-04-06 00:31:42'),(2,NULL,'CREDIT_EXPIRED','Credit ID 5 marked as expired','2026-04-06 00:40:52'),(3,1,'LISTED_FOR_SALE','Credit 6 listed at $50.00','2026-04-06 00:58:57'),(4,1,'LISTED_FOR_SALE','Credit 5 listed at $14.00','2026-04-06 00:59:42'),(5,5,'TRADE_COMPLETED','Bought 99 credits at $11.00','2026-04-06 01:01:59'),(6,NULL,'PROJECT_APPROVED','Project 3 approved','2026-04-06 01:02:10'),(7,NULL,'CREDIT_EXPIRED','Credit ID 5 marked as expired','2026-04-06 01:02:49'),(8,5,'TRADE_COMPLETED','Bought 89 credits at $15.00','2026-04-06 01:06:36'),(9,5,'TRADE_COMPLETED','Bought 20 credits at $18.00','2026-04-06 01:06:48'),(10,1,'LISTED_FOR_SALE','Credit 5 listed at $13.00','2026-04-06 01:08:36'),(11,6,'USER_REGISTERED','New user Veera registered as buyer','2026-04-08 00:55:02'),(12,6,'TRADE_COMPLETED','Bought 10 credits at $13.00','2026-04-08 01:08:38'),(13,6,'LISTED_FOR_SALE','Credit 35 listed at $5.00','2026-04-08 01:08:59'),(14,6,'LISTED_FOR_SALE','Credit 3 listed at $14.00','2026-04-08 01:09:28'),(15,6,'LISTED_FOR_SALE','Credit 5 listed at $18.00','2026-04-08 01:09:58'),(16,6,'LISTED_FOR_SALE','Credit 5 listed at $89.00','2026-04-08 01:10:13'),(17,7,'ACCOUNT_CREATED','Account auto-created for Sanchit with role buyer','2026-04-09 23:40:57'),(18,7,'USER_REGISTERED','New user Sanchit registered as buyer','2026-04-09 23:40:57'),(19,7,'TRADE_COMPLETED','Bought 5 credits at $89.00','2026-04-09 23:56:24'),(20,2,'TRADE_COMPLETED','Bought 100 credits at $22.50','2026-04-10 00:16:15'),(21,4,'TRADE_COMPLETED','Bought 80 credits at $17.00','2026-04-10 00:16:15'),(22,6,'TRADE_COMPLETED','Bought 60 credits at $14.50','2026-04-10 00:16:15'),(23,2,'TRADE_COMPLETED','Bought 45 credits at $21.00','2026-04-10 00:16:15'),(24,4,'TRADE_COMPLETED','Bought 30 credits at $95.00','2026-04-10 00:16:15'),(25,7,'TRADE_COMPLETED','Bought 75 credits at $24.00','2026-04-10 00:16:15'),(26,6,'TRADE_COMPLETED','Bought 110 credits at $19.50','2026-04-10 00:16:15'),(27,2,'TRADE_COMPLETED','Bought 90 credits at $13.75','2026-04-10 00:16:15'),(28,4,'TRADE_COMPLETED','Bought 50 credits at $22.50','2026-04-10 00:16:15'),(29,7,'TRADE_COMPLETED','Bought 70 credits at $17.00','2026-04-10 00:16:15'),(30,2,'TRADE_COMPLETED','Bought 120 credits at $14.50','2026-04-10 00:16:15'),(31,6,'TRADE_COMPLETED','Bought 40 credits at $21.00','2026-04-10 00:16:15'),(32,4,'TRADE_COMPLETED','Bought 85 credits at $24.00','2026-04-10 00:16:15'),(33,7,'TRADE_COMPLETED','Bought 95 credits at $19.50','2026-04-10 00:16:15'),(34,2,'TRADE_COMPLETED','Bought 60 credits at $13.75','2026-04-10 00:16:15'),(35,6,'TRADE_COMPLETED','Bought 25 credits at $95.00','2026-04-10 00:16:15'),(36,4,'TRADE_COMPLETED','Bought 130 credits at $19.50','2026-04-10 00:16:15'),(37,7,'TRADE_COMPLETED','Bought 100 credits at $14.50','2026-04-10 00:16:15'),(38,2,'TRADE_COMPLETED','Bought 55 credits at $24.00','2026-04-10 00:16:15'),(39,6,'TRADE_COMPLETED','Bought 140 credits at $13.75','2026-04-10 00:16:15'),(40,2,'BUY','Purchased 100 credits from Project Amazon Reforestation','2025-01-10 09:30:00'),(41,4,'BUY','Purchased 80 credits from Rajasthan Solar Farm','2025-01-15 11:00:00'),(42,6,'BUY','Purchased 60 credits from North Sea Wind Farm','2025-02-01 14:20:00'),(43,1,'SELL','Listed 250 credits for Amazon Reforestation at $22.50','2024-06-01 08:00:00'),(44,3,'SELL','Listed 180 credits for Rajasthan Solar Farm at $17.00','2024-07-15 08:00:00'),(45,1,'SELL','Listed 320 credits for North Sea Wind Farm at $14.50','2024-08-01 08:00:00'),(46,5,'LOGIN','Admin logged in','2026-04-06 00:21:00'),(47,1,'LOGIN','Alice logged in','2026-04-06 00:22:00'),(48,2,'LOGIN','Bob logged in','2026-04-06 00:23:00'),(49,7,'BUY','Purchased 75 credits from Bengal Mangroves','2025-03-05 09:00:00'),(50,6,'BUY','Purchased 110 credits from Rajasthan Solar Farm','2025-03-12 13:30:00'),(51,3,'TRANSFER','Transferred 50 credits to user 2','2025-04-20 10:00:00'),(52,6,'TRADE_COMPLETED','Bought 5 credits at $22.50','2026-04-10 00:29:03'),(53,6,'LISTED_FOR_SALE','Credit 6 listed at $17.00','2026-04-10 00:30:26'),(54,8,'ACCOUNT_CREATED','Account auto-created for admin with role buyer','2026-04-10 00:40:53'),(55,8,'USER_REGISTERED','New user admin registered as buyer','2026-04-10 00:40:54'),(56,9,'ACCOUNT_CREATED','Account auto-created for purvesh with role buyer','2026-04-14 00:56:05'),(57,9,'USER_REGISTERED','New user purvesh registered as buyer','2026-04-14 00:56:05'),(58,9,'TRADE_COMPLETED','Bought 25 credits at $21.00','2026-04-14 00:57:55'),(59,10,'ACCOUNT_CREATED','Account auto-created for Rudra with role buyer','2026-04-16 00:19:46'),(60,10,'USER_REGISTERED','New user Rudra registered as buyer','2026-04-16 00:19:46'),(61,10,'TRADE_COMPLETED','Bought 15 credits at $17.00','2026-04-16 00:21:58'),(62,10,'LISTED_FOR_SALE','Credit 6 listed at $25.00','2026-04-16 00:23:05'),(63,11,'ACCOUNT_CREATED','Account auto-created for Vikrant with role buyer','2026-04-16 10:52:02'),(64,11,'USER_REGISTERED','New user Vikrant registered as buyer','2026-04-16 10:52:02'),(65,11,'TRADE_COMPLETED','Bought 20 credits at $17.00','2026-04-16 10:53:36'),(66,11,'LISTED_FOR_SALE','Credit 7 listed at $16.00','2026-04-16 10:54:37'),(67,NULL,'PROJECT_APPROVED','Project 6 approved','2026-04-16 18:55:25'),(68,NULL,'PROJECT_REJECTED','Project 7 rejected by admin','2026-04-16 18:55:53'),(69,NULL,'PROJECT_APPROVED','Project 8 approved','2026-04-16 18:55:58'),(70,NULL,'PROJECT_APPROVED','Project 9 approved','2026-04-16 18:56:01'),(71,NULL,'PROJECT_APPROVED','Project 10 approved','2026-04-16 19:13:33'),(72,8,'PROJECT_APPROVED','Project 11 verified by verifier ID 1 and approved','2026-04-17 23:08:40'),(73,NULL,'PROJECT_SUBMITTED','New project submitted: Sundarbans  by company 7','2026-04-17 23:19:24'),(74,8,'PROJECT_APPROVED','Project 15 verified by verifier ID 2 and approved','2026-04-17 23:21:52'),(75,8,'TRADE_COMPLETED','Bought 14 credits at $25.00','2026-04-19 22:00:01');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carbon_credits`
--

DROP TABLE IF EXISTS `carbon_credits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carbon_credits` (
  `credit_id` int NOT NULL AUTO_INCREMENT,
  `proj_id` int NOT NULL,
  `owner_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) DEFAULT '10.00',
  `status` enum('available','sold','expired') DEFAULT 'available',
  `issued_on` date DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`credit_id`),
  KEY `proj_id` (`proj_id`),
  KEY `idx_credits_owner` (`owner_id`),
  KEY `idx_credits_status` (`status`),
  CONSTRAINT `carbon_credits_ibfk_1` FOREIGN KEY (`proj_id`) REFERENCES `project` (`proj_id`),
  CONSTRAINT `carbon_credits_ibfk_2` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carbon_credits`
--

LOCK TABLES `carbon_credits` WRITE;
/*!40000 ALTER TABLE `carbon_credits` DISABLE KEYS */;
INSERT INTO `carbon_credits` VALUES (1,1,1,500,12.50,'sold','2024-01-01','2026-12-31'),(2,2,5,300,15.00,'sold','2024-02-01','2026-12-31'),(3,1,5,200,11.00,'sold','2024-03-01','2026-12-31'),(4,4,5,150,18.00,'sold','2024-04-01','2026-12-31'),(5,1,7,100,89.00,'sold','2024-01-01','2025-01-01'),(6,1,8,250,25.00,'sold','2024-06-01','2026-12-31'),(7,2,11,180,16.00,'available','2024-07-15','2026-12-31'),(8,3,1,320,14.50,'available','2024-08-01','2026-12-31'),(9,4,9,90,21.00,'sold','2024-09-10','2026-12-31'),(10,5,1,400,95.00,'available','2024-10-01','2026-06-30'),(11,1,3,150,24.00,'available','2024-11-01','2027-01-31'),(12,2,1,200,19.50,'available','2024-12-01','2027-03-31'),(13,3,3,275,13.75,'available','2025-01-15','2027-06-30');
/*!40000 ALTER TABLE `carbon_credits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company`
--

DROP TABLE IF EXISTS `company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company` (
  `company_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `industry` varchar(50) DEFAULT NULL,
  `reg_id` int DEFAULT NULL,
  PRIMARY KEY (`company_id`),
  KEY `user_id` (`user_id`),
  KEY `reg_id` (`reg_id`),
  CONSTRAINT `company_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `company_ibfk_2` FOREIGN KEY (`reg_id`) REFERENCES `regulator` (`reg_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company`
--

LOCK TABLES `company` WRITE;
/*!40000 ALTER TABLE `company` DISABLE KEYS */;
INSERT INTO `company` VALUES (1,1,'GreenLeaf Corp','India','Forestry',1),(2,3,'SolarMax Ltd','Germany','Energy',2),(3,2,'BlueSky Inc','USA','Aviation',3),(4,6,'Veera Industries','India','Energy',NULL),(5,7,'Sanchit Infra','India','Forestry',NULL),(6,8,'ADMIN','India','Other',NULL),(7,9,'SNS Industries','India','Technology',NULL),(8,10,'Rudra Industries','India','Agriculture',NULL),(9,11,'Vikas Industries','India','Manufacturing',NULL);
/*!40000 ALTER TABLE `company` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emission`
--

DROP TABLE IF EXISTS `emission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emission` (
  `emitter_id` int NOT NULL AUTO_INCREMENT,
  `company_id` int NOT NULL,
  `emission_limit` int DEFAULT NULL,
  `actual_emission` int DEFAULT NULL,
  `year` int DEFAULT NULL,
  `reg_id` int DEFAULT NULL,
  PRIMARY KEY (`emitter_id`),
  KEY `company_id` (`company_id`),
  KEY `reg_id` (`reg_id`),
  KEY `idx_emission_year` (`year`),
  CONSTRAINT `emission_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`),
  CONSTRAINT `emission_ibfk_2` FOREIGN KEY (`reg_id`) REFERENCES `regulator` (`reg_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emission`
--

LOCK TABLES `emission` WRITE;
/*!40000 ALTER TABLE `emission` DISABLE KEYS */;
INSERT INTO `emission` VALUES (1,1,10000,8500,2024,1),(2,2,15000,16200,2024,2),(3,3,12000,11800,2024,3);
/*!40000 ALTER TABLE `emission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `emission_status`
--

DROP TABLE IF EXISTS `emission_status`;
/*!50001 DROP VIEW IF EXISTS `emission_status`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `emission_status` AS SELECT 
 1 AS `company_name`,
 1 AS `year`,
 1 AS `emission_limit`,
 1 AS `actual_emission`,
 1 AS `surplus`,
 1 AS `compliance_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `leaderboard`
--

DROP TABLE IF EXISTS `leaderboard`;
/*!50001 DROP VIEW IF EXISTS `leaderboard`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `leaderboard` AS SELECT 
 1 AS `username`,
 1 AS `total_trades`,
 1 AS `total_volume`,
 1 AS `credits_held`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `market_summary`
--

DROP TABLE IF EXISTS `market_summary`;
/*!50001 DROP VIEW IF EXISTS `market_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `market_summary` AS SELECT 
 1 AS `credit_id`,
 1 AS `proj_name`,
 1 AS `project_type`,
 1 AS `country`,
 1 AS `seller`,
 1 AS `quantity`,
 1 AS `price`,
 1 AS `total_value`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `price_history`
--

DROP TABLE IF EXISTS `price_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `credit_id` int NOT NULL,
  `old_price` decimal(10,2) DEFAULT NULL,
  `new_price` decimal(10,2) DEFAULT NULL,
  `changed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `credit_id` (`credit_id`),
  CONSTRAINT `price_history_ibfk_1` FOREIGN KEY (`credit_id`) REFERENCES `carbon_credits` (`credit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_history`
--

LOCK TABLES `price_history` WRITE;
/*!40000 ALTER TABLE `price_history` DISABLE KEYS */;
INSERT INTO `price_history` VALUES (1,5,10.00,14.00,'2026-04-06 00:59:42'),(2,5,14.00,13.00,'2026-04-06 01:08:36'),(3,5,13.00,18.00,'2026-04-08 01:09:58'),(4,5,18.00,89.00,'2026-04-08 01:10:13'),(5,6,22.50,17.00,'2026-04-10 00:30:25'),(6,6,17.00,25.00,'2026-04-16 00:23:05'),(7,7,17.00,16.00,'2026-04-16 10:54:37');
/*!40000 ALTER TABLE `price_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project`
--

DROP TABLE IF EXISTS `project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project` (
  `proj_id` int NOT NULL AUTO_INCREMENT,
  `proj_name` varchar(100) DEFAULT NULL,
  `type` enum('reforestation','solar','wind','methane','ocean') DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `longitude` decimal(10,6) DEFAULT NULL,
  `latitude` decimal(10,6) DEFAULT NULL,
  `status` enum('pending','active','completed','rejected') DEFAULT 'pending',
  `company_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `notes` text,
  PRIMARY KEY (`proj_id`),
  KEY `company_id` (`company_id`),
  CONSTRAINT `project_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `company` (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project`
--

LOCK TABLES `project` WRITE;
/*!40000 ALTER TABLE `project` DISABLE KEYS */;
INSERT INTO `project` VALUES (1,'Amazon Reforestation','reforestation','Brazil',-60.000000,-3.000000,'active',1,'2026-04-06 00:21:12',NULL),(2,'Rajasthan Solar Farm','solar','India',72.000000,26.000000,'active',1,'2026-04-06 00:21:12',NULL),(3,'North Sea Wind Farm','wind','Germany',8.000000,55.000000,'active',2,'2026-04-06 00:21:12',NULL),(4,'Bengal Mangroves','ocean','India',88.000000,22.000000,'active',2,'2026-04-06 00:21:12',NULL),(5,'Gujarat Methane Cap','methane','India',72.000000,23.000000,'completed',1,'2026-04-06 00:21:12',NULL),(6,'Himalayan Wind Project','wind','India',77.000000,32.000000,'active',1,'2026-04-16 18:50:50',NULL),(7,'Kerala Solar Initiative','solar','India',76.000000,9.000000,'rejected',2,'2026-04-16 18:50:50',NULL),(8,'Sundarbans Conservation','reforestation','India',89.000000,22.000000,'active',1,'2026-04-16 18:50:50',NULL),(9,'Himalayan Wind Project','wind','India',77.000000,32.000000,'active',1,'2026-04-16 18:50:57',NULL),(10,'Kerala Solar Initiative','solar','India',76.000000,9.000000,'active',2,'2026-04-16 18:50:57',NULL),(11,'Sundarbans Conservation','reforestation','India',89.000000,22.000000,'active',1,'2026-04-16 18:50:57',NULL),(12,'Himalayan Wind Project','wind','India',77.000000,32.000000,'pending',1,'2026-04-17 23:10:32',NULL),(13,'Kerala Solar Initiative','solar','India',76.000000,9.000000,'pending',2,'2026-04-17 23:10:32',NULL),(14,'Sundarbans Conservation','reforestation','India',89.000000,22.000000,'pending',1,'2026-04-17 23:10:32',NULL),(15,'Sundarbans ','reforestation','India',25.900000,89.500000,'active',7,'2026-04-17 23:19:24',NULL);
/*!40000 ALTER TABLE `project` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regulator`
--

DROP TABLE IF EXISTS `regulator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regulator` (
  `reg_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `jurisdiction` varchar(100) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reg_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regulator`
--

LOCK TABLES `regulator` WRITE;
/*!40000 ALTER TABLE `regulator` DISABLE KEYS */;
INSERT INTO `regulator` VALUES (1,'Global Carbon Authority','International','gca@carbon.org','2026-04-06 00:21:12'),(2,'EU Climate Board','Europe','eu@climate.org','2026-04-06 00:21:12'),(3,'India Green Council','India','igc@india.gov','2026-04-06 00:21:12');
/*!40000 ALTER TABLE `regulator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `top_projects`
--

DROP TABLE IF EXISTS `top_projects`;
/*!50001 DROP VIEW IF EXISTS `top_projects`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `top_projects` AS SELECT 
 1 AS `proj_id`,
 1 AS `proj_name`,
 1 AS `country`,
 1 AS `project_type`,
 1 AS `credits_issued`,
 1 AS `total_quantity`,
 1 AS `total_revenue`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `trade_summary`
--

DROP TABLE IF EXISTS `trade_summary`;
/*!50001 DROP VIEW IF EXISTS `trade_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `trade_summary` AS SELECT 
 1 AS `trade_date`,
 1 AS `total_trades`,
 1 AS `total_quantity`,
 1 AS `total_volume`,
 1 AS `avg_price`,
 1 AS `max_price`,
 1 AS `min_price`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `trades`
--

DROP TABLE IF EXISTS `trades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trades` (
  `trade_id` int NOT NULL AUTO_INCREMENT,
  `buyer_id` int NOT NULL,
  `seller_id` int NOT NULL,
  `credit_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `trade_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`trade_id`),
  KEY `credit_id` (`credit_id`),
  KEY `idx_trades_buyer` (`buyer_id`),
  KEY `idx_trades_seller` (`seller_id`),
  CONSTRAINT `trades_ibfk_1` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `trades_ibfk_2` FOREIGN KEY (`seller_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `trades_ibfk_3` FOREIGN KEY (`credit_id`) REFERENCES `carbon_credits` (`credit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trades`
--

LOCK TABLES `trades` WRITE;
/*!40000 ALTER TABLE `trades` DISABLE KEYS */;
INSERT INTO `trades` VALUES (1,1,1,1,50,12.50,'completed','2026-04-06 00:31:42'),(2,5,3,3,99,11.00,'completed','2026-04-06 01:01:59'),(3,5,1,2,89,15.00,'completed','2026-04-06 01:06:36'),(4,5,3,4,20,18.00,'completed','2026-04-06 01:06:48'),(5,6,1,5,10,13.00,'completed','2026-04-08 01:08:38'),(6,7,6,5,5,89.00,'completed','2026-04-09 23:56:24'),(7,2,1,1,100,22.50,'completed','2025-01-10 09:30:00'),(8,4,3,2,80,17.00,'completed','2025-01-15 11:00:00'),(9,6,1,3,60,14.50,'completed','2025-02-01 14:20:00'),(10,2,3,4,45,21.00,'completed','2025-02-14 10:10:00'),(11,4,1,5,30,95.00,'completed','2025-02-20 16:45:00'),(12,7,3,6,75,24.00,'completed','2025-03-05 09:00:00'),(13,6,1,7,110,19.50,'completed','2025-03-12 13:30:00'),(14,2,3,8,90,13.75,'completed','2025-03-20 15:00:00'),(15,4,1,1,50,22.50,'completed','2025-04-01 10:00:00'),(16,7,3,2,70,17.00,'completed','2025-04-08 11:30:00'),(17,2,1,3,120,14.50,'completed','2025-04-15 09:45:00'),(18,6,3,4,40,21.00,'completed','2025-05-01 14:00:00'),(19,4,1,6,85,24.00,'completed','2025-05-10 10:30:00'),(20,7,3,7,95,19.50,'completed','2025-05-18 16:00:00'),(21,2,1,8,60,13.75,'completed','2025-06-01 09:15:00'),(22,6,3,5,25,95.00,'completed','2025-06-10 11:00:00'),(23,4,1,7,130,19.50,'completed','2025-07-01 14:30:00'),(24,7,3,3,100,14.50,'completed','2025-07-15 10:00:00'),(25,2,1,6,55,24.00,'completed','2025-08-01 09:30:00'),(26,6,3,8,140,13.75,'completed','2025-08-20 15:45:00'),(27,6,1,6,5,22.50,'completed','2026-04-10 00:29:03'),(28,9,3,9,25,21.00,'completed','2026-04-14 00:57:55'),(29,10,6,6,15,17.00,'completed','2026-04-16 00:21:58'),(30,11,3,7,20,17.00,'completed','2026-04-16 10:53:36'),(31,8,10,6,14,25.00,'completed','2026-04-19 22:00:01');
/*!40000 ALTER TABLE `trades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `trans_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `type` enum('credit','debit') DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `trans_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`trans_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,625.00,'debit','Bought credit ID 1','2026-04-06 00:31:42'),(2,1,625.00,'credit','Sold credit ID 1','2026-04-06 00:31:42'),(3,5,1089.00,'debit','Bought credit ID 3','2026-04-06 01:01:59'),(4,3,1089.00,'credit','Sold credit ID 3','2026-04-06 01:01:59'),(5,5,1335.00,'debit','Bought credit ID 2','2026-04-06 01:06:36'),(6,1,1335.00,'credit','Sold credit ID 2','2026-04-06 01:06:36'),(7,5,360.00,'debit','Bought credit ID 4','2026-04-06 01:06:48'),(8,3,360.00,'credit','Sold credit ID 4','2026-04-06 01:06:48'),(9,6,130.00,'debit','Bought credit ID 5','2026-04-08 01:08:38'),(10,1,130.00,'credit','Sold credit ID 5','2026-04-08 01:08:38'),(11,7,445.00,'debit','Bought credit ID 5','2026-04-09 23:56:24'),(12,6,445.00,'credit','Sold credit ID 5','2026-04-09 23:56:24'),(13,6,112.50,'debit','Bought credit ID 6','2026-04-10 00:29:03'),(14,1,112.50,'credit','Sold credit ID 6','2026-04-10 00:29:03'),(15,9,525.00,'debit','Bought credit ID 9','2026-04-14 00:57:55'),(16,3,525.00,'credit','Sold credit ID 9','2026-04-14 00:57:55'),(17,10,255.00,'debit','Bought credit ID 6','2026-04-16 00:21:58'),(18,6,255.00,'credit','Sold credit ID 6','2026-04-16 00:21:58'),(19,11,340.00,'debit','Bought credit ID 7','2026-04-16 10:53:36'),(20,3,340.00,'credit','Sold credit ID 7','2026-04-16 10:53:36'),(21,8,350.00,'debit','Bought credit ID 6','2026-04-19 22:00:01'),(22,10,350.00,'credit','Sold credit ID 6','2026-04-19 22:00:01');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `user_activity`
--

DROP TABLE IF EXISTS `user_activity`;
/*!50001 DROP VIEW IF EXISTS `user_activity`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `user_activity` AS SELECT 
 1 AS `user_id`,
 1 AS `username`,
 1 AS `role`,
 1 AS `balance`,
 1 AS `total_trades`,
 1 AS `total_spent`,
 1 AS `last_trade`,
 1 AS `total_actions`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('buyer','seller','admin','verifier') DEFAULT 'buyer',
  `balance` decimal(15,2) DEFAULT '10000.00',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'alice','alice@email.com','pass123','seller',84612.50,'2026-04-06 00:21:12'),(2,'bob','bob@email.com','pass123','buyer',62300.00,'2026-04-06 00:21:12'),(3,'carol','carol@email.com','pass123','seller',72665.00,'2026-04-06 00:21:12'),(4,'dave','dave@email.com','pass123','buyer',43200.00,'2026-04-06 00:21:12'),(5,'admin1','admin@email.com','pass123','admin',97500.00,'2026-04-06 00:21:12'),(6,'Veera','veer.gandhi24@vit.edu','scrypt:32768:8:1$znEF9xhzW3WdJXUs$9bcbe7e7136f7ab97eec5475ddfbcbc85eeb4156942ced222157f6baf696b59971cc37865e08ba580c3fd4de4b7b979aa35a5f8bfecff0c4efade3044af6f75a','buyer',39042.50,'2026-04-08 00:55:02'),(7,'Sanchit','sanchit.borikar24@vit.edu','scrypt:32768:8:1$nF3ekgSP4SFLILeX$77d6fa12f46a2f774af766a47c1f6fc5abde95641f0718cbbcc80623195d009c44dc422c256599bf32770a610857af4f6954f818e1d019096134481a48a82de3','buyer',29400.00,'2026-04-09 23:40:57'),(8,'admin','admincarbon123@gmail.com','scrypt:32768:8:1$kMMxVyI5nzbqffMt$43fda83086a5dc376dd840e9328e463e0c54c24f0d9f03272d93766ffca00689b221301cf37ba4bf6d4ab28ab8ce331f155a0e6042f2d765c456f45530c2ea7f','admin',9650.00,'2026-04-10 00:40:53'),(9,'purvesh','veer.gandhi79@gmail.com','scrypt:32768:8:1$1iH5xfSQ6dsEJalO$b330acce3dfdfda6a240f6234284f1368b96a328b4c3084b254a3d9729f693ff2bfac3ca7d3093e84bf04df1f41af0a823e7b192a06215bd9df0dca80c8be1d4','buyer',9475.00,'2026-04-14 00:56:05'),(10,'Rudra','rudra24@vit.edu','scrypt:32768:8:1$DeKwyXROdz7WKLXq$b176e0c8ea5811b27eb8c663e6679a102b61bfd63e61a3f5e4d1b56d7d7c8ca4e76c0702d17aca0f1684f3929a4c53ba25ac73b0aa98e6323ce7d06bff6c0511','buyer',10095.00,'2026-04-16 00:19:46'),(11,'Vikrant','Vikrant24@vit.edu','scrypt:32768:8:1$8hZKRrYDjFjKwRAX$8ec04b3a4c1adfb6a811a171e3389bf9a851d2bcd43f56662cedea1db8e894a930a2a152b5c6bd63ad08e4bdbea3718539876fb5869a1958de627f3a284e515f','buyer',9660.00,'2026-04-16 10:52:02');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `verification`
--

DROP TABLE IF EXISTS `verification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `verification` (
  `verifier_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `join_date` date DEFAULT NULL,
  PRIMARY KEY (`verifier_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `verification_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verification`
--

LOCK TABLES `verification` WRITE;
/*!40000 ALTER TABLE `verification` DISABLE KEYS */;
INSERT INTO `verification` VALUES (1,5,'Admin Verifier','2024-01-01'),(2,5,'Senior Verifier 1','2024-06-01'),(3,5,'Senior Verifier 2','2024-07-01');
/*!40000 ALTER TABLE `verification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `verification_link`
--

DROP TABLE IF EXISTS `verification_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `verification_link` (
  `proj_id` int NOT NULL,
  `verifier_id` int NOT NULL,
  `verified_on` date DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`proj_id`,`verifier_id`),
  KEY `verifier_id` (`verifier_id`),
  CONSTRAINT `verification_link_ibfk_1` FOREIGN KEY (`proj_id`) REFERENCES `project` (`proj_id`),
  CONSTRAINT `verification_link_ibfk_2` FOREIGN KEY (`verifier_id`) REFERENCES `verification` (`verifier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verification_link`
--

LOCK TABLES `verification_link` WRITE;
/*!40000 ALTER TABLE `verification_link` DISABLE KEYS */;
INSERT INTO `verification_link` VALUES (1,1,'2024-03-01','Passed all checks'),(2,1,'2024-04-01','Solar output verified'),(11,1,'2026-04-17',''),(15,2,'2026-04-17','Project Done');
/*!40000 ALTER TABLE `verification_link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `emission_status`
--

/*!50001 DROP VIEW IF EXISTS `emission_status`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `emission_status` AS select `c`.`company_name` AS `company_name`,`e`.`year` AS `year`,`e`.`emission_limit` AS `emission_limit`,`e`.`actual_emission` AS `actual_emission`,(`e`.`emission_limit` - `e`.`actual_emission`) AS `surplus`,(case when (`e`.`actual_emission` <= `e`.`emission_limit`) then 'Compliant' else 'Non-Compliant' end) AS `compliance_status` from (`emission` `e` join `company` `c` on((`e`.`company_id` = `c`.`company_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `leaderboard`
--

/*!50001 DROP VIEW IF EXISTS `leaderboard`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `leaderboard` AS select `u`.`username` AS `username`,count(`t`.`trade_id`) AS `total_trades`,coalesce(sum((`t`.`price` * `t`.`quantity`)),0) AS `total_volume`,`get_total_credits`(`u`.`user_id`) AS `credits_held` from (`users` `u` left join `trades` `t` on((`u`.`user_id` = `t`.`buyer_id`))) group by `u`.`user_id`,`u`.`username` order by `total_volume` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `market_summary`
--

/*!50001 DROP VIEW IF EXISTS `market_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `market_summary` AS select `cc`.`credit_id` AS `credit_id`,`p`.`proj_name` AS `proj_name`,`p`.`type` AS `project_type`,`p`.`country` AS `country`,`u`.`username` AS `seller`,`cc`.`quantity` AS `quantity`,`cc`.`price` AS `price`,(`cc`.`price` * `cc`.`quantity`) AS `total_value` from ((`carbon_credits` `cc` join `project` `p` on((`cc`.`proj_id` = `p`.`proj_id`))) join `users` `u` on((`cc`.`owner_id` = `u`.`user_id`))) where (`cc`.`status` = 'available') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `top_projects`
--

/*!50001 DROP VIEW IF EXISTS `top_projects`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `top_projects` AS select `p`.`proj_id` AS `proj_id`,`p`.`proj_name` AS `proj_name`,`p`.`country` AS `country`,`p`.`type` AS `project_type`,count(distinct `c`.`credit_id`) AS `credits_issued`,ifnull(sum(`c`.`quantity`),0) AS `total_quantity`,ifnull(sum((`t`.`price` * `t`.`quantity`)),0) AS `total_revenue`,`p`.`status` AS `status` from ((`project` `p` left join `carbon_credits` `c` on((`p`.`proj_id` = `c`.`proj_id`))) left join `trades` `t` on((`c`.`credit_id` = `t`.`credit_id`))) group by `p`.`proj_id`,`p`.`proj_name`,`p`.`country`,`p`.`type`,`p`.`status` order by `total_revenue` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `trade_summary`
--

/*!50001 DROP VIEW IF EXISTS `trade_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `trade_summary` AS select cast(`trades`.`trade_date` as date) AS `trade_date`,count(0) AS `total_trades`,sum(`trades`.`quantity`) AS `total_quantity`,sum((`trades`.`price` * `trades`.`quantity`)) AS `total_volume`,avg(`trades`.`price`) AS `avg_price`,max(`trades`.`price`) AS `max_price`,min(`trades`.`price`) AS `min_price` from `trades` group by cast(`trades`.`trade_date` as date) order by `trade_date` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `user_activity`
--

/*!50001 DROP VIEW IF EXISTS `user_activity`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `user_activity` AS select `u`.`user_id` AS `user_id`,`u`.`username` AS `username`,`u`.`role` AS `role`,`u`.`balance` AS `balance`,count(distinct `t`.`trade_id`) AS `total_trades`,ifnull(sum((`t`.`price` * `t`.`quantity`)),0) AS `total_spent`,max(`t`.`trade_date`) AS `last_trade`,count(distinct `a`.`log_id`) AS `total_actions` from ((`users` `u` left join `trades` `t` on((`u`.`user_id` = `t`.`buyer_id`))) left join `audit_log` `a` on((`u`.`user_id` = `a`.`user_id`))) group by `u`.`user_id`,`u`.`username`,`u`.`role`,`u`.`balance` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-21 14:14:58
