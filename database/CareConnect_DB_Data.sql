-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: careconnect
-- ------------------------------------------------------
-- Server version	8.0.44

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

--
-- Table structure for table `admin_logs`
--

DROP TABLE IF EXISTS `admin_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `admin_id` int DEFAULT NULL,
  `action` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_logs`
--

LOCK TABLES `admin_logs` WRITE;
/*!40000 ALTER TABLE `admin_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adoption_requests`
--

DROP TABLE IF EXISTS `adoption_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adoption_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int DEFAULT NULL,
  `resident_id` int DEFAULT NULL,
  `home_id` int DEFAULT NULL,
  `request_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT 'PENDING',
  `admin_remark` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adoption_requests`
--

LOCK TABLES `adoption_requests` WRITE;
/*!40000 ALTER TABLE `adoption_requests` DISABLE KEYS */;
INSERT INTO `adoption_requests` VALUES (1,4,3,1,'2026-01-28 17:46:47','REJECTED',NULL),(2,4,3,1,'2026-01-28 17:47:02','APPROVED',NULL),(3,4,3,1,'2026-01-28 17:55:16','REJECTED',''),(4,4,3,1,'2026-01-28 17:55:30','APPROVED',NULL),(5,4,3,1,'2026-01-29 15:10:07','APPROVED',NULL),(6,4,3,1,'2026-01-29 15:19:02','APPROVED',NULL),(7,4,1,1,'2026-01-31 15:49:03','REJECTED',NULL),(8,4,1,1,'2026-01-31 16:49:36','REJECTED',NULL),(9,1,1,1,'2026-03-19 16:21:54','APPROVED',NULL),(10,4,1,1,'2026-04-20 16:25:25','REJECTED',NULL);
/*!40000 ALTER TABLE `adoption_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donations`
--

DROP TABLE IF EXISTS `donations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int NOT NULL,
  `institution_id` int NOT NULL,
  `donation_type` enum('MONEY','ITEMS') NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `item_description` varchar(255) DEFAULT NULL,
  `donation_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('PENDING','RECEIVED') DEFAULT 'PENDING',
  PRIMARY KEY (`id`),
  KEY `donor_id` (`donor_id`),
  KEY `institution_id` (`institution_id`),
  CONSTRAINT `donations_ibfk_1` FOREIGN KEY (`donor_id`) REFERENCES `users` (`id`),
  CONSTRAINT `donations_ibfk_2` FOREIGN KEY (`institution_id`) REFERENCES `institution_profile` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations`
--

LOCK TABLES `donations` WRITE;
/*!40000 ALTER TABLE `donations` DISABLE KEYS */;
INSERT INTO `donations` VALUES (1,1,1,'MONEY',100.00,'','2025-12-30 17:29:08','PENDING'),(2,1,1,'MONEY',NULL,'','2026-01-20 16:49:51','PENDING');
/*!40000 ALTER TABLE `donations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donations1`
--

DROP TABLE IF EXISTS `donations1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donations1` (
  `id` int NOT NULL AUTO_INCREMENT,
  `donor_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `utr` varchar(100) DEFAULT NULL,
  `donated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations1`
--

LOCK TABLES `donations1` WRITE;
/*!40000 ALTER TABLE `donations1` DISABLE KEYS */;
/*!40000 ALTER TABLE `donations1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donor_profile`
--

DROP TABLE IF EXISTS `donor_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_profile` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `donor_type` enum('INDIVIDUAL','COMPANY') DEFAULT NULL,
  `preferred_donation` enum('MONEY','ITEMS','BOTH') DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `donor_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donor_profile`
--

LOCK TABLES `donor_profile` WRITE;
/*!40000 ALTER TABLE `donor_profile` DISABLE KEYS */;
INSERT INTO `donor_profile` VALUES (1,1,'INDIVIDUAL','MONEY','chittoor','2025-12-30 17:02:56'),(2,3,'INDIVIDUAL','MONEY','tirupathi','2025-12-30 18:02:37'),(3,4,'INDIVIDUAL','MONEY','tirupathi','2026-01-28 17:18:35');
/*!40000 ALTER TABLE `donor_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `home_photos`
--

DROP TABLE IF EXISTS `home_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_photos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `institution_id` int DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `is_banner` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `institution_id` (`institution_id`),
  CONSTRAINT `home_photos_ibfk_1` FOREIGN KEY (`institution_id`) REFERENCES `institution_profile` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_photos`
--

LOCK TABLES `home_photos` WRITE;
/*!40000 ALTER TABLE `home_photos` DISABLE KEYS */;
/*!40000 ALTER TABLE `home_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `institution_profile`
--

DROP TABLE IF EXISTS `institution_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `institution_profile` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `institution_type` enum('OLDAGE_HOME','ORPHANAGE') NOT NULL,
  `institution_name` varchar(150) NOT NULL,
  `registration_number` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `total_capacity` int DEFAULT NULL,
  `facilities` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text,
  `established_year` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_city` (`city`),
  CONSTRAINT `institution_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `institution_profile`
--

LOCK TABLES `institution_profile` WRITE;
/*!40000 ALTER TABLE `institution_profile` DISABLE KEYS */;
INSERT INTO `institution_profile` VALUES (1,2,'OLDAGE_HOME','Oldage home kalavakunta','12345','Kalavakunta','chittoor','andhra pradesh',100,'','2025-12-30 17:12:14',NULL,NULL);
/*!40000 ALTER TABLE `institution_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,4,'❌ Your adoption request was rejected'),(2,4,'❌ Your adoption request was rejected'),(3,4,'❌ Your adoption request was rejected'),(4,4,'❌ Your adoption request was rejected');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resident_photos`
--

DROP TABLE IF EXISTS `resident_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resident_photos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `resident_id` int DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `resident_id` (`resident_id`),
  CONSTRAINT `resident_photos_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resident_photos`
--

LOCK TABLES `resident_photos` WRITE;
/*!40000 ALTER TABLE `resident_photos` DISABLE KEYS */;
/*!40000 ALTER TABLE `resident_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `residents`
--

DROP TABLE IF EXISTS `residents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `residents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `institution_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `health_condition` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bio` text,
  `photo` varchar(200) DEFAULT NULL,
  `adopted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `institution_id` (`institution_id`),
  CONSTRAINT `residents_ibfk_1` FOREIGN KEY (`institution_id`) REFERENCES `institution_profile` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `residents`
--

LOCK TABLES `residents` WRITE;
/*!40000 ALTER TABLE `residents` DISABLE KEYS */;
INSERT INTO `residents` VALUES (1,1,'Ramesh',72,'Male','Diabetes','2026-01-29 16:58:58','Living here since 2015. Needs regular medical support.','Ramesh.jpg',1),(2,1,'Lakshmi',68,'Female','BP','2026-01-29 16:58:58','Orphaned. Educated up to intermediate. Certified in Hotel Management.','Lakshimi.jpg',0),(3,1,'Sravya',72,'Female','Physically fit','2026-01-29 16:58:58','Orphaned. Supported by this home. Living here since 2025.','Sravya.jpg',1),(4,1,'Karthik',58,'Male','Good Health','2026-01-29 16:58:58','Living since 2000. Looking for work opportunities.','karthik.jpg',0),(5,1,'Sai Teja',68,'Male','Leg fracture','2026-01-29 16:58:58','Living since 2023. Educated up to 10th standard.','sai teja.jpg',0);
/*!40000 ALTER TABLE `residents` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 22:15:21
