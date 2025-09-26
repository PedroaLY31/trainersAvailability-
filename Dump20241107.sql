-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: trainersdisponibilitydb
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
INSERT INTO `areas` VALUES (1,'Programação',NULL,NULL),(2,'Análise de Dados',NULL,NULL),(3,'Redes',NULL,NULL),(4,'Cloud',NULL,NULL),(5,'Softskills',NULL,NULL);
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `availabilities`
--

DROP TABLE IF EXISTS `availabilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `availabilities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `dia` date NOT NULL,
  `periodo` enum('manha','tarde') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('branco','disponivel','indisponivel','reservado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'branco',
  `user_id` bigint unsigned NOT NULL,
  `ufcd_id` bigint unsigned DEFAULT NULL,
  `course_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `availabilities_user_id_foreign` (`user_id`),
  KEY `availabilities_ufcd_id_foreign` (`ufcd_id`),
  KEY `availabilities_course_id_foreign` (`course_id`),
  CONSTRAINT `availabilities_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `availabilities_ufcd_id_foreign` FOREIGN KEY (`ufcd_id`) REFERENCES `ufcds` (`id`),
  CONSTRAINT `availabilities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=486 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `availabilities`
--

LOCK TABLES `availabilities` WRITE;
/*!40000 ALTER TABLE `availabilities` DISABLE KEYS */;
INSERT INTO `availabilities` VALUES (1,'2024-11-04','manha','branco',2,NULL,NULL,NULL,NULL),(2,'2024-11-05','manha','branco',2,NULL,NULL,NULL,NULL),(3,'2024-11-05','tarde','branco',2,NULL,NULL,NULL,NULL),(4,'2024-11-04','tarde','branco',2,NULL,NULL,NULL,NULL),(5,'2024-11-06','tarde','branco',2,NULL,NULL,NULL,NULL),(6,'2024-11-06','manha','branco',2,NULL,NULL,NULL,NULL),(7,'2024-11-07','manha','disponivel',2,NULL,NULL,NULL,NULL),(8,'2024-11-07','tarde','disponivel',2,NULL,NULL,NULL,NULL),(9,'2024-11-08','manha','disponivel',2,NULL,NULL,NULL,NULL),(10,'2024-11-09','manha','branco',2,NULL,NULL,NULL,NULL),(11,'2024-11-10','manha','branco',2,NULL,NULL,NULL,NULL),(12,'2024-11-11','manha','branco',2,NULL,NULL,NULL,NULL),(13,'2024-11-12','manha','branco',2,NULL,NULL,NULL,NULL),(14,'2024-11-13','manha','branco',2,NULL,NULL,NULL,NULL),(15,'2024-11-14','manha','branco',2,NULL,NULL,NULL,NULL),(16,'2024-11-15','manha','reservado',2,NULL,NULL,NULL,NULL),(17,'2024-11-16','manha','branco',2,NULL,NULL,NULL,NULL),(18,'2024-11-14','tarde','branco',2,NULL,NULL,NULL,NULL),(19,'2024-11-15','tarde','reservado',2,NULL,NULL,NULL,NULL),(20,'2024-11-13','tarde','branco',2,NULL,NULL,NULL,NULL),(21,'2024-11-12','tarde','branco',2,NULL,NULL,NULL,NULL),(22,'2024-11-11','tarde','branco',2,NULL,NULL,NULL,NULL),(23,'2024-11-10','tarde','branco',2,NULL,NULL,NULL,NULL),(24,'2024-11-16','tarde','branco',2,NULL,NULL,NULL,NULL),(25,'2024-11-23','manha','branco',2,NULL,NULL,NULL,NULL),(26,'2024-11-23','tarde','branco',2,NULL,NULL,NULL,NULL),(27,'2024-11-22','tarde','branco',2,NULL,NULL,NULL,NULL),(28,'2024-11-22','manha','branco',2,NULL,NULL,NULL,NULL),(29,'2024-11-21','manha','branco',2,NULL,NULL,NULL,NULL),(30,'2024-11-21','tarde','branco',2,NULL,NULL,NULL,NULL),(31,'2024-11-20','tarde','reservado',2,NULL,NULL,NULL,NULL),(32,'2024-11-20','manha','reservado',2,NULL,NULL,NULL,NULL),(33,'2024-11-19','manha','branco',2,NULL,NULL,NULL,NULL),(34,'2024-11-19','tarde','branco',2,NULL,NULL,NULL,NULL),(35,'2024-11-18','tarde','branco',2,NULL,NULL,NULL,NULL),(36,'2024-11-18','manha','branco',2,NULL,NULL,NULL,NULL),(37,'2024-11-17','manha','branco',2,NULL,NULL,NULL,NULL),(38,'2024-11-17','tarde','branco',2,NULL,NULL,NULL,NULL),(39,'2024-11-24','manha','branco',2,NULL,NULL,NULL,NULL),(40,'2024-11-24','tarde','branco',2,NULL,NULL,NULL,NULL),(41,'2024-11-25','tarde','disponivel',2,NULL,NULL,NULL,NULL),(42,'2024-11-25','manha','reservado',2,NULL,NULL,NULL,NULL),(43,'2024-11-26','manha','reservado',2,NULL,NULL,NULL,NULL),(44,'2024-11-26','tarde','disponivel',2,NULL,NULL,NULL,NULL),(45,'2024-11-27','tarde','reservado',2,NULL,NULL,NULL,NULL),(46,'2024-11-27','manha','reservado',2,NULL,NULL,NULL,NULL),(47,'2024-11-28','manha','reservado',2,NULL,NULL,NULL,NULL),(48,'2024-11-28','tarde','reservado',2,NULL,NULL,NULL,NULL),(49,'2024-11-29','tarde','reservado',2,NULL,NULL,NULL,NULL),(50,'2024-11-29','manha','reservado',2,NULL,NULL,NULL,NULL),(51,'2024-11-30','manha','branco',2,NULL,NULL,NULL,NULL),(52,'2024-11-30','tarde','branco',2,NULL,NULL,NULL,NULL),(53,'2024-12-07','manha','branco',2,NULL,NULL,NULL,NULL),(54,'2024-12-06','manha','reservado',2,NULL,NULL,NULL,NULL),(55,'2024-12-05','manha','reservado',2,NULL,NULL,NULL,NULL),(56,'2024-12-01','manha','branco',2,NULL,NULL,NULL,NULL),(57,'2024-12-02','manha','reservado',2,NULL,NULL,NULL,NULL),(58,'2024-12-03','manha','reservado',2,NULL,NULL,NULL,NULL),(59,'2024-12-04','manha','reservado',2,NULL,NULL,NULL,NULL),(60,'2024-12-01','tarde','branco',2,NULL,NULL,NULL,NULL),(61,'2024-12-02','tarde','reservado',2,NULL,NULL,NULL,NULL),(62,'2024-12-03','tarde','reservado',2,NULL,NULL,NULL,NULL),(63,'2024-12-04','tarde','reservado',2,NULL,NULL,NULL,NULL),(64,'2024-12-05','tarde','reservado',2,NULL,NULL,NULL,NULL),(65,'2024-12-06','tarde','reservado',2,NULL,NULL,NULL,NULL),(66,'2024-12-07','tarde','branco',2,NULL,NULL,NULL,NULL),(67,'2024-11-08','tarde','disponivel',2,NULL,NULL,NULL,NULL),(68,'2024-11-05','manha','reservado',8,NULL,NULL,NULL,NULL),(69,'2024-11-05','tarde','indisponivel',8,NULL,NULL,NULL,NULL),(70,'2024-11-06','manha','reservado',8,NULL,NULL,NULL,NULL),(71,'2024-11-06','tarde','reservado',8,NULL,NULL,NULL,NULL),(72,'2024-11-07','manha','reservado',8,NULL,NULL,NULL,NULL),(73,'2024-11-07','tarde','branco',8,NULL,NULL,NULL,NULL),(74,'2024-11-08','manha','reservado',8,NULL,NULL,NULL,NULL),(75,'2024-11-08','tarde','branco',8,NULL,NULL,NULL,NULL),(76,'2024-11-09','manha','reservado',8,NULL,NULL,NULL,NULL),(77,'2024-11-09','tarde','branco',8,NULL,NULL,NULL,NULL),(78,'2024-11-10','manha','branco',8,NULL,NULL,NULL,NULL),(79,'2024-11-11','manha','branco',8,NULL,NULL,NULL,NULL),(80,'2024-11-16','manha','branco',8,NULL,NULL,NULL,NULL),(81,'2024-11-16','tarde','branco',8,NULL,NULL,NULL,NULL),(82,'2024-11-15','tarde','branco',8,NULL,NULL,NULL,NULL),(83,'2024-11-15','manha','reservado',8,NULL,NULL,NULL,NULL),(84,'2024-11-11','tarde','branco',8,NULL,NULL,NULL,NULL),(85,'2024-11-12','tarde','branco',8,NULL,NULL,NULL,NULL),(86,'2024-11-12','manha','branco',8,NULL,NULL,NULL,NULL),(87,'2024-11-13','manha','branco',8,NULL,NULL,NULL,NULL),(88,'2024-11-13','tarde','branco',8,NULL,NULL,NULL,NULL),(89,'2024-11-14','tarde','branco',8,NULL,NULL,NULL,NULL),(90,'2024-11-14','manha','branco',8,NULL,NULL,NULL,NULL),(91,'2024-11-18','manha','branco',8,NULL,NULL,NULL,NULL),(92,'2024-11-18','tarde','branco',8,NULL,NULL,NULL,NULL),(93,'2024-11-19','tarde','branco',8,NULL,NULL,NULL,NULL),(94,'2024-11-19','manha','branco',8,NULL,NULL,NULL,NULL),(95,'2024-11-20','manha','branco',8,NULL,NULL,NULL,NULL),(96,'2024-11-20','tarde','branco',8,NULL,NULL,NULL,NULL),(97,'2024-11-21','manha','branco',8,NULL,NULL,NULL,NULL),(98,'2024-11-21','tarde','branco',8,NULL,NULL,NULL,NULL),(99,'2024-11-22','manha','branco',8,NULL,NULL,NULL,NULL),(100,'2024-11-22','tarde','branco',8,NULL,NULL,NULL,NULL),(101,'2024-11-23','tarde','branco',8,NULL,NULL,NULL,NULL),(102,'2024-11-23','manha','branco',8,NULL,NULL,NULL,NULL),(103,'2024-12-09','manha','disponivel',2,NULL,NULL,NULL,NULL),(104,'2024-12-09','tarde','disponivel',2,NULL,NULL,NULL,NULL),(105,'2024-12-10','tarde','disponivel',2,NULL,NULL,NULL,NULL),(106,'2024-12-10','manha','disponivel',2,NULL,NULL,NULL,NULL),(107,'2024-12-11','manha','disponivel',2,NULL,NULL,NULL,NULL),(108,'2024-12-11','tarde','disponivel',2,NULL,NULL,NULL,NULL),(109,'2024-12-12','tarde','disponivel',2,NULL,NULL,NULL,NULL),(110,'2024-12-12','manha','disponivel',2,NULL,NULL,NULL,NULL),(111,'2024-12-13','manha','disponivel',2,NULL,NULL,NULL,NULL),(112,'2024-12-13','tarde','disponivel',2,NULL,NULL,NULL,NULL),(113,'2024-12-20','manha','disponivel',2,NULL,NULL,NULL,NULL),(114,'2024-12-20','tarde','disponivel',2,NULL,NULL,NULL,NULL),(115,'2024-12-19','tarde','disponivel',2,NULL,NULL,NULL,NULL),(116,'2024-12-19','manha','disponivel',2,NULL,NULL,NULL,NULL),(117,'2024-12-18','manha','disponivel',2,NULL,NULL,NULL,NULL),(118,'2024-12-18','tarde','disponivel',2,NULL,NULL,NULL,NULL),(119,'2024-12-17','tarde','disponivel',2,NULL,NULL,NULL,NULL),(120,'2024-12-17','manha','disponivel',2,NULL,NULL,NULL,NULL),(121,'2024-12-16','manha','disponivel',2,NULL,NULL,NULL,NULL),(122,'2024-12-16','tarde','disponivel',2,NULL,NULL,NULL,NULL),(123,'2025-01-01','manha','branco',2,NULL,NULL,NULL,NULL),(124,'2025-01-01','tarde','branco',2,NULL,NULL,NULL,NULL),(125,'2025-01-02','tarde','branco',2,NULL,NULL,NULL,NULL),(126,'2025-01-02','manha','branco',2,NULL,NULL,NULL,NULL),(127,'2025-01-06','manha','disponivel',2,NULL,NULL,NULL,NULL),(128,'2025-01-06','tarde','disponivel',2,NULL,NULL,NULL,NULL),(129,'2025-01-07','tarde','disponivel',2,NULL,NULL,NULL,NULL),(130,'2025-01-07','manha','disponivel',2,NULL,NULL,NULL,NULL),(131,'2025-01-08','manha','disponivel',2,NULL,NULL,NULL,NULL),(132,'2025-01-08','tarde','disponivel',2,NULL,NULL,NULL,NULL),(133,'2025-01-09','tarde','disponivel',2,NULL,NULL,NULL,NULL),(134,'2025-01-09','manha','disponivel',2,NULL,NULL,NULL,NULL),(135,'2025-01-10','manha','disponivel',2,NULL,NULL,NULL,NULL),(136,'2025-01-10','tarde','disponivel',2,NULL,NULL,NULL,NULL),(137,'2025-01-11','tarde','branco',2,NULL,NULL,NULL,NULL),(138,'2025-01-11','manha','branco',2,NULL,NULL,NULL,NULL),(139,'2025-01-16','manha','disponivel',2,NULL,NULL,NULL,NULL),(140,'2025-01-16','tarde','disponivel',2,NULL,NULL,NULL,NULL),(141,'2025-01-15','tarde','disponivel',2,NULL,NULL,NULL,NULL),(142,'2025-01-15','manha','disponivel',2,NULL,NULL,NULL,NULL),(143,'2025-01-17','manha','indisponivel',2,NULL,NULL,NULL,NULL),(144,'2025-01-17','tarde','indisponivel',2,NULL,NULL,NULL,NULL),(145,'2025-01-14','manha','disponivel',2,NULL,NULL,NULL,NULL),(146,'2025-01-14','tarde','disponivel',2,NULL,NULL,NULL,NULL),(147,'2025-01-13','tarde','disponivel',2,NULL,NULL,NULL,NULL),(148,'2025-01-13','manha','disponivel',2,NULL,NULL,NULL,NULL),(149,'2025-01-20','manha','indisponivel',2,NULL,NULL,NULL,NULL),(150,'2025-01-20','tarde','indisponivel',2,NULL,NULL,NULL,NULL),(151,'2025-01-21','tarde','disponivel',2,NULL,NULL,NULL,NULL),(152,'2025-01-21','manha','disponivel',2,NULL,NULL,NULL,NULL),(153,'2025-01-22','manha','disponivel',2,NULL,NULL,NULL,NULL),(154,'2025-01-22','tarde','disponivel',2,NULL,NULL,NULL,NULL),(155,'2025-01-23','tarde','disponivel',2,NULL,NULL,NULL,NULL),(156,'2025-01-23','manha','disponivel',2,NULL,NULL,NULL,NULL),(157,'2025-01-24','manha','disponivel',2,NULL,NULL,NULL,NULL),(158,'2025-01-24','tarde','disponivel',2,NULL,NULL,NULL,NULL),(159,'2025-01-27','manha','disponivel',2,NULL,NULL,NULL,NULL),(160,'2025-01-27','tarde','disponivel',2,NULL,NULL,NULL,NULL),(161,'2025-01-28','tarde','disponivel',2,NULL,NULL,NULL,NULL),(162,'2025-01-28','manha','disponivel',2,NULL,NULL,NULL,NULL),(163,'2025-01-29','manha','disponivel',2,NULL,NULL,NULL,NULL),(164,'2025-01-29','tarde','disponivel',2,NULL,NULL,NULL,NULL),(165,'2025-01-30','tarde','disponivel',2,NULL,NULL,NULL,NULL),(166,'2025-01-30','manha','disponivel',2,NULL,NULL,NULL,NULL),(167,'2025-01-31','manha','disponivel',2,NULL,NULL,NULL,NULL),(168,'2025-01-31','tarde','disponivel',2,NULL,NULL,NULL,NULL),(169,'2025-02-07','tarde','disponivel',2,NULL,NULL,NULL,NULL),(170,'2025-02-07','manha','disponivel',2,NULL,NULL,NULL,NULL),(171,'2025-02-06','manha','disponivel',2,NULL,NULL,NULL,NULL),(172,'2025-02-06','tarde','disponivel',2,NULL,NULL,NULL,NULL),(173,'2025-02-05','tarde','disponivel',2,NULL,NULL,NULL,NULL),(174,'2025-02-05','manha','disponivel',2,NULL,NULL,NULL,NULL),(175,'2025-02-04','manha','disponivel',2,NULL,NULL,NULL,NULL),(176,'2025-02-04','tarde','disponivel',2,NULL,NULL,NULL,NULL),(177,'2025-02-03','tarde','disponivel',2,NULL,NULL,NULL,NULL),(178,'2025-02-03','manha','disponivel',2,NULL,NULL,NULL,NULL),(179,'2025-02-10','manha','disponivel',2,NULL,NULL,NULL,NULL),(180,'2025-02-10','tarde','disponivel',2,NULL,NULL,NULL,NULL),(181,'2025-02-11','tarde','disponivel',2,NULL,NULL,NULL,NULL),(182,'2025-02-11','manha','disponivel',2,NULL,NULL,NULL,NULL),(183,'2025-02-12','manha','disponivel',2,NULL,NULL,NULL,NULL),(184,'2025-02-12','tarde','disponivel',2,NULL,NULL,NULL,NULL),(185,'2025-02-13','tarde','disponivel',2,NULL,NULL,NULL,NULL),(186,'2025-02-13','manha','disponivel',2,NULL,NULL,NULL,NULL),(187,'2025-02-14','manha','disponivel',2,NULL,NULL,NULL,NULL),(188,'2025-02-14','tarde','disponivel',2,NULL,NULL,NULL,NULL),(189,'2025-02-21','manha','disponivel',2,NULL,NULL,NULL,NULL),(190,'2025-02-21','tarde','disponivel',2,NULL,NULL,NULL,NULL),(191,'2025-02-20','tarde','disponivel',2,NULL,NULL,NULL,NULL),(192,'2025-02-20','manha','disponivel',2,NULL,NULL,NULL,NULL),(193,'2025-02-19','manha','disponivel',2,NULL,NULL,NULL,NULL),(194,'2025-02-19','tarde','disponivel',2,NULL,NULL,NULL,NULL),(195,'2025-02-18','tarde','disponivel',2,NULL,NULL,NULL,NULL),(196,'2025-02-18','manha','disponivel',2,NULL,NULL,NULL,NULL),(197,'2025-02-17','manha','disponivel',2,NULL,NULL,NULL,NULL),(198,'2025-02-17','tarde','disponivel',2,NULL,NULL,NULL,NULL),(199,'2025-02-24','manha','disponivel',2,NULL,NULL,NULL,NULL),(200,'2025-02-24','tarde','disponivel',2,NULL,NULL,NULL,NULL),(201,'2025-02-25','tarde','disponivel',2,NULL,NULL,NULL,NULL),(202,'2025-02-25','manha','disponivel',2,NULL,NULL,NULL,NULL),(203,'2025-02-26','manha','disponivel',2,NULL,NULL,NULL,NULL),(204,'2025-02-26','tarde','disponivel',2,NULL,NULL,NULL,NULL),(205,'2025-02-27','tarde','disponivel',2,NULL,NULL,NULL,NULL),(206,'2025-02-28','manha','disponivel',2,NULL,NULL,NULL,NULL),(207,'2025-02-28','tarde','disponivel',2,NULL,NULL,NULL,NULL),(208,'2025-02-27','manha','disponivel',2,NULL,NULL,NULL,NULL),(209,'2025-03-03','manha','disponivel',2,NULL,NULL,NULL,NULL),(210,'2025-03-03','tarde','disponivel',2,NULL,NULL,NULL,NULL),(211,'2025-03-04','tarde','disponivel',2,NULL,NULL,NULL,NULL),(212,'2025-03-04','manha','disponivel',2,NULL,NULL,NULL,NULL),(213,'2025-03-05','manha','disponivel',2,NULL,NULL,NULL,NULL),(214,'2025-03-05','tarde','disponivel',2,NULL,NULL,NULL,NULL),(215,'2025-03-06','tarde','disponivel',2,NULL,NULL,NULL,NULL),(216,'2025-03-06','manha','disponivel',2,NULL,NULL,NULL,NULL),(217,'2025-03-07','manha','disponivel',2,NULL,NULL,NULL,NULL),(218,'2025-03-07','tarde','disponivel',2,NULL,NULL,NULL,NULL),(219,'2024-11-25','manha','indisponivel',5,NULL,NULL,NULL,NULL),(220,'2024-11-25','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(221,'2024-11-18','manha','disponivel',5,NULL,NULL,NULL,NULL),(222,'2024-11-18','tarde','disponivel',5,NULL,NULL,NULL,NULL),(223,'2024-11-19','tarde','disponivel',5,NULL,NULL,NULL,NULL),(224,'2024-11-19','manha','disponivel',5,NULL,NULL,NULL,NULL),(225,'2024-11-20','manha','disponivel',5,NULL,NULL,NULL,NULL),(226,'2024-11-20','tarde','disponivel',5,NULL,NULL,NULL,NULL),(227,'2024-11-21','tarde','disponivel',5,NULL,NULL,NULL,NULL),(228,'2024-11-21','manha','disponivel',5,NULL,NULL,NULL,NULL),(229,'2024-11-22','manha','indisponivel',5,NULL,NULL,NULL,NULL),(230,'2024-11-22','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(231,'2024-11-26','manha','indisponivel',5,NULL,NULL,NULL,NULL),(232,'2024-11-26','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(233,'2024-11-27','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(234,'2024-11-27','manha','indisponivel',5,NULL,NULL,NULL,NULL),(235,'2024-11-28','manha','indisponivel',5,NULL,NULL,NULL,NULL),(236,'2024-11-28','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(237,'2024-11-29','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(238,'2024-11-29','manha','indisponivel',5,NULL,NULL,NULL,NULL),(239,'2024-12-02','manha','reservado',5,NULL,NULL,NULL,NULL),(240,'2024-12-02','tarde','reservado',5,NULL,NULL,NULL,NULL),(241,'2024-12-03','tarde','reservado',5,NULL,NULL,NULL,NULL),(242,'2024-12-03','manha','reservado',5,NULL,NULL,NULL,NULL),(243,'2024-12-04','manha','reservado',5,NULL,NULL,NULL,NULL),(244,'2024-12-04','tarde','reservado',5,NULL,NULL,NULL,NULL),(245,'2024-12-05','tarde','reservado',5,NULL,NULL,NULL,NULL),(246,'2024-12-05','manha','reservado',5,NULL,NULL,NULL,NULL),(247,'2024-12-06','manha','reservado',5,NULL,NULL,NULL,NULL),(248,'2024-12-06','tarde','reservado',5,NULL,NULL,NULL,NULL),(249,'2024-12-09','manha','disponivel',5,NULL,NULL,NULL,NULL),(250,'2024-12-09','tarde','disponivel',5,NULL,NULL,NULL,NULL),(251,'2024-12-16','manha','disponivel',5,NULL,NULL,NULL,NULL),(252,'2024-12-16','tarde','disponivel',5,NULL,NULL,NULL,NULL),(253,'2024-12-17','tarde','disponivel',5,NULL,NULL,NULL,NULL),(254,'2024-12-17','manha','disponivel',5,NULL,NULL,NULL,NULL),(255,'2024-12-18','manha','disponivel',5,NULL,NULL,NULL,NULL),(256,'2024-12-18','tarde','disponivel',5,NULL,NULL,NULL,NULL),(257,'2024-12-19','tarde','disponivel',5,NULL,NULL,NULL,NULL),(258,'2024-12-19','manha','disponivel',5,NULL,NULL,NULL,NULL),(259,'2024-12-20','manha','indisponivel',5,NULL,NULL,NULL,NULL),(260,'2024-12-20','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(261,'2024-12-13','tarde','disponivel',5,NULL,NULL,NULL,NULL),(262,'2024-12-13','manha','disponivel',5,NULL,NULL,NULL,NULL),(263,'2024-12-12','manha','disponivel',5,NULL,NULL,NULL,NULL),(264,'2024-12-12','tarde','disponivel',5,NULL,NULL,NULL,NULL),(265,'2024-12-11','tarde','disponivel',5,NULL,NULL,NULL,NULL),(266,'2024-12-11','manha','disponivel',5,NULL,NULL,NULL,NULL),(267,'2024-12-10','manha','disponivel',5,NULL,NULL,NULL,NULL),(268,'2024-12-10','tarde','disponivel',5,NULL,NULL,NULL,NULL),(269,'2025-02-03','manha','disponivel',5,NULL,NULL,NULL,NULL),(270,'2025-02-03','tarde','disponivel',5,NULL,NULL,NULL,NULL),(271,'2025-02-04','tarde','disponivel',5,NULL,NULL,NULL,NULL),(272,'2025-02-04','manha','disponivel',5,NULL,NULL,NULL,NULL),(273,'2025-02-05','manha','disponivel',5,NULL,NULL,NULL,NULL),(274,'2025-02-05','tarde','disponivel',5,NULL,NULL,NULL,NULL),(275,'2025-02-06','tarde','disponivel',5,NULL,NULL,NULL,NULL),(276,'2025-02-06','manha','disponivel',5,NULL,NULL,NULL,NULL),(277,'2025-02-07','manha','disponivel',5,NULL,NULL,NULL,NULL),(278,'2025-02-07','tarde','disponivel',5,NULL,NULL,NULL,NULL),(279,'2025-02-14','manha','disponivel',5,NULL,NULL,NULL,NULL),(280,'2025-02-14','tarde','disponivel',5,NULL,NULL,NULL,NULL),(281,'2025-02-13','tarde','disponivel',5,NULL,NULL,NULL,NULL),(282,'2025-02-13','manha','disponivel',5,NULL,NULL,NULL,NULL),(283,'2025-02-12','manha','disponivel',5,NULL,NULL,NULL,NULL),(284,'2025-02-12','tarde','disponivel',5,NULL,NULL,NULL,NULL),(285,'2025-02-11','tarde','disponivel',5,NULL,NULL,NULL,NULL),(286,'2025-02-11','manha','disponivel',5,NULL,NULL,NULL,NULL),(287,'2025-02-10','manha','disponivel',5,NULL,NULL,NULL,NULL),(288,'2025-02-10','tarde','disponivel',5,NULL,NULL,NULL,NULL),(289,'2025-05-02','manha','indisponivel',5,NULL,NULL,NULL,NULL),(290,'2025-05-02','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(291,'2025-05-01','manha','indisponivel',5,NULL,NULL,NULL,NULL),(292,'2025-05-01','tarde','indisponivel',5,NULL,NULL,NULL,NULL),(293,'2025-05-05','manha','disponivel',5,NULL,NULL,NULL,NULL),(294,'2025-05-05','tarde','disponivel',5,NULL,NULL,NULL,NULL),(295,'2025-05-06','tarde','disponivel',5,NULL,NULL,NULL,NULL),(296,'2025-05-06','manha','disponivel',5,NULL,NULL,NULL,NULL),(297,'2025-05-07','manha','disponivel',5,NULL,NULL,NULL,NULL),(298,'2025-05-07','tarde','disponivel',5,NULL,NULL,NULL,NULL),(299,'2025-05-08','manha','disponivel',5,NULL,NULL,NULL,NULL),(300,'2025-05-08','tarde','disponivel',5,NULL,NULL,NULL,NULL),(301,'2025-05-09','tarde','disponivel',5,NULL,NULL,NULL,NULL),(302,'2025-05-09','manha','disponivel',5,NULL,NULL,NULL,NULL),(303,'2025-05-16','manha','disponivel',5,NULL,NULL,NULL,NULL),(304,'2025-05-16','tarde','disponivel',5,NULL,NULL,NULL,NULL),(305,'2025-05-15','tarde','disponivel',5,NULL,NULL,NULL,NULL),(306,'2025-05-15','manha','disponivel',5,NULL,NULL,NULL,NULL),(307,'2025-05-14','manha','disponivel',5,NULL,NULL,NULL,NULL),(308,'2025-05-14','tarde','disponivel',5,NULL,NULL,NULL,NULL),(309,'2025-05-13','tarde','disponivel',5,NULL,NULL,NULL,NULL),(310,'2025-05-13','manha','disponivel',5,NULL,NULL,NULL,NULL),(311,'2025-05-12','manha','disponivel',5,NULL,NULL,NULL,NULL),(312,'2025-05-12','tarde','disponivel',5,NULL,NULL,NULL,NULL),(313,'2025-05-19','manha','disponivel',5,NULL,NULL,NULL,NULL),(314,'2025-05-19','tarde','disponivel',5,NULL,NULL,NULL,NULL),(315,'2025-05-20','tarde','disponivel',5,NULL,NULL,NULL,NULL),(316,'2025-05-20','manha','disponivel',5,NULL,NULL,NULL,NULL),(317,'2025-05-21','manha','disponivel',5,NULL,NULL,NULL,NULL),(318,'2025-05-21','tarde','disponivel',5,NULL,NULL,NULL,NULL),(319,'2025-05-22','tarde','disponivel',5,NULL,NULL,NULL,NULL),(320,'2025-05-22','manha','disponivel',5,NULL,NULL,NULL,NULL),(321,'2025-05-23','manha','disponivel',5,NULL,NULL,NULL,NULL),(322,'2025-05-23','tarde','disponivel',5,NULL,NULL,NULL,NULL),(323,'2025-05-30','manha','disponivel',5,NULL,NULL,NULL,NULL),(324,'2025-05-30','tarde','disponivel',5,NULL,NULL,NULL,NULL),(325,'2025-05-29','tarde','disponivel',5,NULL,NULL,NULL,NULL),(326,'2025-05-29','manha','disponivel',5,NULL,NULL,NULL,NULL),(327,'2025-05-28','manha','disponivel',5,NULL,NULL,NULL,NULL),(328,'2025-05-28','tarde','disponivel',5,NULL,NULL,NULL,NULL),(329,'2025-05-27','tarde','disponivel',5,NULL,NULL,NULL,NULL),(330,'2025-05-27','manha','disponivel',5,NULL,NULL,NULL,NULL),(331,'2025-05-26','manha','disponivel',5,NULL,NULL,NULL,NULL),(332,'2025-05-26','tarde','disponivel',5,NULL,NULL,NULL,NULL),(333,'2025-02-03','manha','disponivel',4,NULL,NULL,NULL,NULL),(334,'2025-02-03','tarde','disponivel',4,NULL,NULL,NULL,NULL),(335,'2025-02-04','tarde','disponivel',4,NULL,NULL,NULL,NULL),(336,'2025-02-04','manha','disponivel',4,NULL,NULL,NULL,NULL),(337,'2025-02-05','manha','disponivel',4,NULL,NULL,NULL,NULL),(338,'2025-02-05','tarde','disponivel',4,NULL,NULL,NULL,NULL),(339,'2025-02-06','tarde','disponivel',4,NULL,NULL,NULL,NULL),(340,'2025-02-06','manha','disponivel',4,NULL,NULL,NULL,NULL),(341,'2025-02-07','manha','disponivel',4,NULL,NULL,NULL,NULL),(342,'2025-02-07','tarde','disponivel',4,NULL,NULL,NULL,NULL),(343,'2025-02-14','manha','disponivel',4,NULL,NULL,NULL,NULL),(344,'2025-02-14','tarde','disponivel',4,NULL,NULL,NULL,NULL),(345,'2025-02-13','tarde','disponivel',4,NULL,NULL,NULL,NULL),(346,'2025-02-13','manha','disponivel',4,NULL,NULL,NULL,NULL),(347,'2025-02-12','manha','disponivel',4,NULL,NULL,NULL,NULL),(348,'2025-02-12','tarde','disponivel',4,NULL,NULL,NULL,NULL),(349,'2025-02-11','tarde','disponivel',4,NULL,NULL,NULL,NULL),(350,'2025-02-11','manha','disponivel',4,NULL,NULL,NULL,NULL),(351,'2025-02-10','manha','disponivel',4,NULL,NULL,NULL,NULL),(352,'2025-02-10','tarde','disponivel',4,NULL,NULL,NULL,NULL),(353,'2025-02-17','manha','disponivel',4,NULL,NULL,NULL,NULL),(354,'2025-02-17','tarde','disponivel',4,NULL,NULL,NULL,NULL),(355,'2025-02-18','tarde','disponivel',4,NULL,NULL,NULL,NULL),(356,'2025-02-18','manha','disponivel',4,NULL,NULL,NULL,NULL),(357,'2025-02-19','manha','disponivel',4,NULL,NULL,NULL,NULL),(358,'2025-02-19','tarde','disponivel',4,NULL,NULL,NULL,NULL),(359,'2025-02-20','tarde','disponivel',4,NULL,NULL,NULL,NULL),(360,'2025-02-20','manha','disponivel',4,NULL,NULL,NULL,NULL),(361,'2025-02-21','manha','disponivel',4,NULL,NULL,NULL,NULL),(362,'2025-02-21','tarde','disponivel',4,NULL,NULL,NULL,NULL),(363,'2025-02-24','manha','disponivel',4,NULL,NULL,NULL,NULL),(364,'2025-02-24','tarde','disponivel',4,NULL,NULL,NULL,NULL),(365,'2025-03-03','manha','disponivel',4,NULL,NULL,NULL,NULL),(366,'2025-03-03','tarde','disponivel',4,NULL,NULL,NULL,NULL),(367,'2025-03-04','tarde','disponivel',4,NULL,NULL,NULL,NULL),(368,'2025-03-04','manha','disponivel',4,NULL,NULL,NULL,NULL),(369,'2025-03-05','manha','disponivel',4,NULL,NULL,NULL,NULL),(370,'2025-03-05','tarde','disponivel',4,NULL,NULL,NULL,NULL),(371,'2025-03-06','tarde','disponivel',4,NULL,NULL,NULL,NULL),(372,'2025-03-06','manha','disponivel',4,NULL,NULL,NULL,NULL),(373,'2025-03-07','manha','disponivel',4,NULL,NULL,NULL,NULL),(374,'2025-03-07','tarde','disponivel',4,NULL,NULL,NULL,NULL),(375,'2025-02-28','tarde','disponivel',4,NULL,NULL,NULL,NULL),(376,'2025-02-28','manha','disponivel',4,NULL,NULL,NULL,NULL),(377,'2025-02-27','manha','disponivel',4,NULL,NULL,NULL,NULL),(378,'2025-02-27','tarde','disponivel',4,NULL,NULL,NULL,NULL),(379,'2025-02-26','tarde','disponivel',4,NULL,NULL,NULL,NULL),(380,'2025-02-26','manha','disponivel',4,NULL,NULL,NULL,NULL),(381,'2025-02-25','manha','disponivel',4,NULL,NULL,NULL,NULL),(382,'2025-02-25','tarde','disponivel',4,NULL,NULL,NULL,NULL),(383,'2025-03-10','manha','disponivel',4,NULL,NULL,NULL,NULL),(384,'2025-03-10','tarde','disponivel',4,NULL,NULL,NULL,NULL),(385,'2025-03-17','manha','disponivel',4,NULL,NULL,NULL,NULL),(386,'2025-03-17','tarde','disponivel',4,NULL,NULL,NULL,NULL),(387,'2025-03-24','manha','disponivel',4,NULL,NULL,NULL,NULL),(388,'2025-03-24','tarde','disponivel',4,NULL,NULL,NULL,NULL),(389,'2025-03-31','manha','indisponivel',4,NULL,NULL,NULL,NULL),(390,'2025-03-31','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(391,'2025-04-01','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(392,'2025-04-01','manha','indisponivel',4,NULL,NULL,NULL,NULL),(393,'2025-04-02','manha','indisponivel',4,NULL,NULL,NULL,NULL),(394,'2025-04-02','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(395,'2025-04-03','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(396,'2025-04-03','manha','indisponivel',4,NULL,NULL,NULL,NULL),(397,'2025-04-04','manha','indisponivel',4,NULL,NULL,NULL,NULL),(398,'2025-04-04','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(399,'2025-03-28','tarde','indisponivel',4,NULL,NULL,NULL,NULL),(400,'2025-03-28','manha','indisponivel',4,NULL,NULL,NULL,NULL),(401,'2025-03-27','manha','disponivel',4,NULL,NULL,NULL,NULL),(402,'2025-03-27','tarde','disponivel',4,NULL,NULL,NULL,NULL),(403,'2025-03-26','tarde','disponivel',4,NULL,NULL,NULL,NULL),(404,'2025-03-26','manha','disponivel',4,NULL,NULL,NULL,NULL),(405,'2025-03-25','manha','disponivel',4,NULL,NULL,NULL,NULL),(406,'2025-03-25','tarde','disponivel',4,NULL,NULL,NULL,NULL),(407,'2025-03-18','tarde','disponivel',4,NULL,NULL,NULL,NULL),(408,'2025-03-18','manha','disponivel',4,NULL,NULL,NULL,NULL),(409,'2025-03-19','manha','disponivel',4,NULL,NULL,NULL,NULL),(410,'2025-03-19','tarde','disponivel',4,NULL,NULL,NULL,NULL),(411,'2025-03-20','tarde','disponivel',4,NULL,NULL,NULL,NULL),(412,'2025-03-21','manha','disponivel',4,NULL,NULL,NULL,NULL),(413,'2025-03-20','manha','disponivel',4,NULL,NULL,NULL,NULL),(414,'2025-03-21','tarde','disponivel',4,NULL,NULL,NULL,NULL),(415,'2025-03-14','tarde','disponivel',4,NULL,NULL,NULL,NULL),(416,'2025-03-14','manha','disponivel',4,NULL,NULL,NULL,NULL),(417,'2025-03-13','manha','disponivel',4,NULL,NULL,NULL,NULL),(418,'2025-03-13','tarde','disponivel',4,NULL,NULL,NULL,NULL),(419,'2025-03-12','tarde','disponivel',4,NULL,NULL,NULL,NULL),(420,'2025-03-12','manha','disponivel',4,NULL,NULL,NULL,NULL),(421,'2025-03-11','manha','disponivel',4,NULL,NULL,NULL,NULL),(422,'2025-03-11','tarde','disponivel',4,NULL,NULL,NULL,NULL),(423,'2025-04-07','manha','disponivel',4,NULL,NULL,NULL,NULL),(424,'2025-04-07','tarde','disponivel',4,NULL,NULL,NULL,NULL),(425,'2025-04-14','manha','disponivel',4,NULL,NULL,NULL,NULL),(426,'2025-04-14','tarde','disponivel',4,NULL,NULL,NULL,NULL),(427,'2025-04-21','manha','disponivel',4,NULL,NULL,NULL,NULL),(428,'2025-04-21','tarde','disponivel',4,NULL,NULL,NULL,NULL),(429,'2025-04-22','tarde','disponivel',4,NULL,NULL,NULL,NULL),(430,'2025-04-22','manha','disponivel',4,NULL,NULL,NULL,NULL),(431,'2025-04-23','manha','disponivel',4,NULL,NULL,NULL,NULL),(432,'2025-04-23','tarde','disponivel',4,NULL,NULL,NULL,NULL),(433,'2025-04-24','tarde','disponivel',4,NULL,NULL,NULL,NULL),(434,'2025-04-24','manha','disponivel',4,NULL,NULL,NULL,NULL),(435,'2025-04-25','manha','disponivel',4,NULL,NULL,NULL,NULL),(436,'2025-04-25','tarde','disponivel',4,NULL,NULL,NULL,NULL),(437,'2025-04-18','tarde','disponivel',4,NULL,NULL,NULL,NULL),(438,'2025-04-18','manha','disponivel',4,NULL,NULL,NULL,NULL),(439,'2025-04-17','manha','disponivel',4,NULL,NULL,NULL,NULL),(440,'2025-04-17','tarde','disponivel',4,NULL,NULL,NULL,NULL),(441,'2025-04-16','tarde','disponivel',4,NULL,NULL,NULL,NULL),(442,'2025-04-16','manha','disponivel',4,NULL,NULL,NULL,NULL),(443,'2025-04-15','manha','disponivel',4,NULL,NULL,NULL,NULL),(444,'2025-04-15','tarde','disponivel',4,NULL,NULL,NULL,NULL),(445,'2025-04-08','tarde','disponivel',4,NULL,NULL,NULL,NULL),(446,'2025-04-08','manha','disponivel',4,NULL,NULL,NULL,NULL),(447,'2025-04-09','manha','disponivel',4,NULL,NULL,NULL,NULL),(448,'2025-04-09','tarde','disponivel',4,NULL,NULL,NULL,NULL),(449,'2025-04-10','tarde','disponivel',4,NULL,NULL,NULL,NULL),(450,'2025-04-10','manha','disponivel',4,NULL,NULL,NULL,NULL),(451,'2025-04-11','manha','disponivel',4,NULL,NULL,NULL,NULL),(452,'2025-04-11','tarde','disponivel',4,NULL,NULL,NULL,NULL),(453,'2024-12-02','manha','reservado',8,NULL,NULL,NULL,NULL),(454,'2024-12-03','manha','reservado',8,NULL,NULL,NULL,NULL),(455,'2024-12-03','tarde','disponivel',8,NULL,NULL,NULL,NULL),(456,'2024-12-04','manha','reservado',8,NULL,NULL,NULL,NULL),(457,'2024-12-04','tarde','disponivel',8,NULL,NULL,NULL,NULL),(458,'2024-12-05','tarde','disponivel',8,NULL,NULL,NULL,NULL),(459,'2024-12-06','manha','indisponivel',8,NULL,NULL,NULL,NULL),(460,'2024-12-06','tarde','disponivel',8,NULL,NULL,NULL,NULL),(461,'2024-12-07','manha','branco',8,NULL,NULL,NULL,NULL),(462,'2024-12-16','manha','disponivel',8,NULL,NULL,NULL,NULL),(463,'2024-12-16','tarde','disponivel',8,NULL,NULL,NULL,NULL),(464,'2024-12-17','manha','disponivel',8,NULL,NULL,NULL,NULL),(465,'2024-12-17','tarde','disponivel',8,NULL,NULL,NULL,NULL),(466,'2024-12-18','manha','disponivel',8,NULL,NULL,NULL,NULL),(467,'2024-12-18','tarde','disponivel',8,NULL,NULL,NULL,NULL),(468,'2024-12-19','manha','disponivel',8,NULL,NULL,NULL,NULL),(469,'2024-12-19','tarde','disponivel',8,NULL,NULL,NULL,NULL),(470,'2024-12-20','manha','disponivel',8,NULL,NULL,NULL,NULL),(471,'2024-12-20','tarde','disponivel',8,NULL,NULL,NULL,NULL),(472,'2024-12-21','manha','disponivel',8,NULL,NULL,NULL,NULL),(473,'2024-12-21','tarde','disponivel',8,NULL,NULL,NULL,NULL),(474,'2024-12-23','manha','indisponivel',8,NULL,NULL,NULL,NULL),(475,'2024-12-23','tarde','indisponivel',8,NULL,NULL,NULL,NULL),(476,'2024-12-24','manha','indisponivel',8,NULL,NULL,NULL,NULL),(477,'2024-12-24','tarde','indisponivel',8,NULL,NULL,NULL,NULL),(478,'2024-12-25','manha','indisponivel',8,NULL,NULL,NULL,NULL),(479,'2024-12-25','tarde','indisponivel',8,NULL,NULL,NULL,NULL),(480,'2024-12-31','manha','disponivel',8,NULL,NULL,NULL,NULL),(481,'2025-01-03','tarde','disponivel',8,NULL,NULL,NULL,NULL),(482,'2025-01-04','manha','disponivel',8,NULL,NULL,NULL,NULL),(483,'2025-01-06','tarde','disponivel',8,NULL,NULL,NULL,NULL),(484,'2025-01-08','manha','disponivel',8,NULL,NULL,NULL,NULL),(485,'2025-01-09','tarde','indisponivel',8,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `availabilities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('16fbfb40147d9effa4476e5e8d31814e','i:1;',1730817537),('16fbfb40147d9effa4476e5e8d31814e:timer','i:1730817537;',1730817537),('30431f7d6e2ceb137277e3d8a302f420','i:2;',1730983355),('30431f7d6e2ceb137277e3d8a302f420:timer','i:1730983355;',1730983355),('3ff157dd0053c121bdd2bd7e1d359335','i:1;',1730990756),('3ff157dd0053c121bdd2bd7e1d359335:timer','i:1730990756;',1730990756),('84f0e085fe361e9a177465f27a2044b2','i:1;',1730979409),('84f0e085fe361e9a177465f27a2044b2:timer','i:1730979409;',1730979409),('a8d53f082ac93001e368f7124a9e7ec1','i:1;',1730990493),('a8d53f082ac93001e368f7124a9e7ec1:timer','i:1730990493;',1730990493),('ae0eb85d4c6b44a5cffead6f4286c121','i:1;',1730802326),('ae0eb85d4c6b44a5cffead6f4286c121:timer','i:1730802326;',1730802326),('bruno@gmail.com|127.0.0.1','i:1;',1730817537),('bruno@gmail.com|127.0.0.1:timer','i:1730817537;',1730817537),('d54f25f1216b7a947ed756c266868c6f','i:1;',1730979785),('d54f25f1216b7a947ed756c266868c6f:timer','i:1730979785;',1730979785),('eed3f671ce2d8da6d823c6d24bb064da','i:1;',1730980386),('eed3f671ce2d8da6d823c6d24bb064da:timer','i:1730980386;',1730980386),('f10ae32325d547cfd40d6fae6d8a3988','i:1;',1730983854),('f10ae32325d547cfd40d6fae6d8a3988:timer','i:1730983854;',1730983854);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `nr_horas` int DEFAULT NULL,
  `localizacao` bigint unsigned NOT NULL,
  `area` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `courses_localizacao_foreign` (`localizacao`),
  CONSTRAINT `courses_localizacao_foreign` FOREIGN KEY (`localizacao`) REFERENCES `locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'24PRT481SDEV04','Software Dev','2024-06-11','2024-11-11',600,1,'Development','2024-10-29 23:40:31','2024-11-07 14:14:00'),(2,'24PRT512WMOB04','Web & Mobile 2024','2024-11-12','2025-03-06',600,5,'Development','2024-10-29 23:43:22','2024-10-29 23:43:22'),(6,'24PRT481SDED24','Web Design','2024-11-07','2025-02-28',300,3,'Design','2024-11-07 11:07:24','2024-11-07 11:07:24'),(7,'24PRT481SDEV05','Software Developer','2024-11-18','2025-03-14',600,1,'Development','2024-11-07 11:40:22','2024-11-07 11:49:04'),(8,'24PRT481SDED78','Soft dev','2024-11-11','2025-01-31',300,1,'Development','2024-11-07 14:46:37','2024-11-07 14:46:37');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses_ufcds`
--

DROP TABLE IF EXISTS `courses_ufcds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses_ufcds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ufcd_id` bigint unsigned NOT NULL,
  `curso_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `courses_ufcds_ufcd_id_foreign` (`ufcd_id`),
  KEY `courses_ufcds_curso_id_foreign` (`curso_id`),
  CONSTRAINT `courses_ufcds_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `courses_ufcds_ufcd_id_foreign` FOREIGN KEY (`ufcd_id`) REFERENCES `ufcds` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses_ufcds`
--

LOCK TABLES `courses_ufcds` WRITE;
/*!40000 ALTER TABLE `courses_ufcds` DISABLE KEYS */;
INSERT INTO `courses_ufcds` VALUES (10,4,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(11,5,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(12,9,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(13,10,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(14,11,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(15,22,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(16,23,2,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(82,2,6,'2024-11-07 11:07:24','2024-11-07 11:07:24'),(83,4,6,'2024-11-07 11:07:24','2024-11-07 11:07:24'),(84,5,6,'2024-11-07 11:07:24','2024-11-07 11:07:24'),(85,6,6,'2024-11-07 11:07:24','2024-11-07 11:07:24'),(109,2,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(110,4,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(111,5,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(112,6,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(113,8,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(114,10,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(115,11,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(116,24,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(117,25,7,'2024-11-07 11:49:04','2024-11-07 11:49:04'),(118,2,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(119,4,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(120,5,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(121,6,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(122,8,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(123,10,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(124,11,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(125,24,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(126,25,1,'2024-11-07 14:14:00','2024-11-07 14:14:00'),(127,1,8,'2024-11-07 14:46:37','2024-11-07 14:46:37'),(128,2,8,'2024-11-07 14:46:37','2024-11-07 14:46:37'),(129,4,8,'2024-11-07 14:46:37','2024-11-07 14:46:37');
/*!40000 ALTER TABLE `courses_ufcds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses_users`
--

DROP TABLE IF EXISTS `courses_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses_users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `curso_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `courses_users_curso_id_foreign` (`curso_id`),
  KEY `courses_users_user_id_foreign` (`user_id`),
  CONSTRAINT `courses_users_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `courses_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses_users`
--

LOCK TABLES `courses_users` WRITE;
/*!40000 ALTER TABLE `courses_users` DISABLE KEYS */;
INSERT INTO `courses_users` VALUES (1,1,1,'2024-10-29 23:40:31','2024-10-29 23:40:31'),(2,2,1,'2024-10-29 23:43:22','2024-10-29 23:43:22'),(6,6,3,'2024-11-07 11:07:24','2024-11-07 11:07:24'),(7,7,9,'2024-11-07 11:40:22','2024-11-07 11:40:22'),(8,8,9,'2024-11-07 14:46:37','2024-11-07 14:46:37');
/*!40000 ALTER TABLE `courses_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `distrito` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,'Porto',NULL,NULL),(2,'Braga',NULL,NULL),(3,'Lisboa',NULL,NULL),(4,'Remoto',NULL,NULL),(5,'Leça da Palmeira',NULL,NULL),(6,'Aveiro',NULL,NULL),(7,'Marco de Canaveses',NULL,NULL),(8,'Viseu',NULL,NULL);
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations_users`
--

DROP TABLE IF EXISTS `locations_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations_users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `location_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `locations_users_user_id_foreign` (`user_id`),
  KEY `locations_users_location_id_foreign` (`location_id`),
  CONSTRAINT `locations_users_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `locations_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations_users`
--

LOCK TABLES `locations_users` WRITE;
/*!40000 ALTER TABLE `locations_users` DISABLE KEYS */;
INSERT INTO `locations_users` VALUES (6,6,2,'2024-11-05 10:26:36','2024-11-05 10:26:36'),(7,6,4,'2024-11-05 10:26:36','2024-11-05 10:26:36'),(11,5,1,'2024-11-07 11:36:32','2024-11-07 11:36:32'),(12,5,4,'2024-11-07 11:36:32','2024-11-07 11:36:32'),(16,4,1,'2024-11-07 11:42:25','2024-11-07 11:42:25'),(17,4,2,'2024-11-07 11:42:25','2024-11-07 11:42:25'),(18,4,4,'2024-11-07 11:42:25','2024-11-07 11:42:25'),(19,4,5,'2024-11-07 11:42:25','2024-11-07 11:42:25'),(20,2,1,'2024-11-07 11:52:47','2024-11-07 11:52:47'),(21,2,2,'2024-11-07 11:52:47','2024-11-07 11:52:47'),(22,2,4,'2024-11-07 11:52:47','2024-11-07 11:52:47'),(23,2,5,'2024-11-07 11:52:47','2024-11-07 11:52:47'),(24,2,6,'2024-11-07 11:52:47','2024-11-07 11:52:47'),(25,8,1,'2024-11-07 14:44:11','2024-11-07 14:44:11'),(26,8,2,'2024-11-07 14:44:11','2024-11-07 14:44:11'),(27,8,4,'2024-11-07 14:44:11','2024-11-07 14:44:11');
/*!40000 ALTER TABLE `locations_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000001_create_cache_table',1),(2,'2024_10_19_123947_create_users_table',1),(3,'2024_10_19_124133_create_locations_table',1),(4,'2024_10_19_124143_create_locations_users_table',1),(5,'2024_10_19_124244_create_courses_table',1),(6,'2024_10_19_124252_create_courses_users_table',1),(7,'2024_10_19_124312_create_ufcds_table',1),(8,'2024_10_19_124334_create_courses_ufcds_table',1),(9,'2024_10_19_124408_create_ufcds_users_table',1),(10,'2024_10_19_124606_create_availabilities_table',1),(11,'2024_10_19_133712_create_sessions_table',1),(12,'2024_10_23_094838_create_areas_table',1),(13,'2024_10_23_095046_add_areas_to_ufcd_table',1),(14,'2024_10_28_091547_create_events_table',1),(15,'2024_11_04_125128_create_notifications_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('5d7SPucggO5HzDcLvw2IqW4MjgpekVMjXXZYwcEP',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWxrRWZyalZjenRFcWp1V1dNdEE0eE1iRWRlWmlLeHZKcXR3Yk5YQiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fX0=',1730991385);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ufcds`
--

DROP TABLE IF EXISTS `ufcds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ufcds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `area_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ufcds_area_id_foreign` (`area_id`),
  CONSTRAINT `ufcds_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ufcds`
--

LOCK TABLES `ufcds` WRITE;
/*!40000 ALTER TABLE `ufcds` DISABLE KEYS */;
INSERT INTO `ufcds` VALUES (1,'Programação C',NULL,NULL,1),(2,'Programação Java',NULL,NULL,1),(3,'Programação Python',NULL,NULL,1),(4,'Programação WEB client-side (HTML, CSS, JS)',NULL,NULL,1),(5,'Programação WEB server-side (PHP)',NULL,NULL,1),(6,'Frameworks client-side (Angular)',NULL,NULL,1),(7,'Frameworks client-side (React)',NULL,NULL,1),(8,'Frameworks server-side (Laravel)',NULL,NULL,1),(9,'Programação Mobile (Android-Java)',NULL,NULL,1),(10,'Programação Mobile (Android-Kotlin)',NULL,NULL,1),(11,'Programação Mobile (iOS - Swift)',NULL,NULL,1),(12,'Power BI',NULL,NULL,2),(13,'Excel (inicial)',NULL,NULL,2),(14,'Excel (avançado)',NULL,NULL,2),(15,'Power Query e Dashboards',NULL,NULL,2),(16,'Programação em R',NULL,NULL,2),(17,'Instalação e configuração de redes',NULL,NULL,3),(18,'Fundamentos de Cibersegurança',NULL,NULL,3),(19,'Windows Server',NULL,NULL,3),(20,'Linux Server',NULL,NULL,3),(21,'Pfsense',NULL,NULL,3),(22,'Azure',NULL,NULL,4),(23,'AWS',NULL,NULL,4),(24,'Comunicação assertiva','2024-11-07 11:48:10','2024-11-07 11:48:10',5),(25,'Inglês Técnico','2024-11-07 11:48:33','2024-11-07 11:48:33',5);
/*!40000 ALTER TABLE `ufcds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ufcds_users`
--

DROP TABLE IF EXISTS `ufcds_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ufcds_users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `ufcd_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ufcds_users_user_id_foreign` (`user_id`),
  KEY `ufcds_users_ufcd_id_foreign` (`ufcd_id`),
  CONSTRAINT `ufcds_users_ufcd_id_foreign` FOREIGN KEY (`ufcd_id`) REFERENCES `ufcds` (`id`),
  CONSTRAINT `ufcds_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ufcds_users`
--

LOCK TABLES `ufcds_users` WRITE;
/*!40000 ALTER TABLE `ufcds_users` DISABLE KEYS */;
INSERT INTO `ufcds_users` VALUES (1,2,1,'2024-11-05 09:26:38','2024-11-05 09:26:38'),(2,2,2,'2024-11-05 09:26:39','2024-11-05 09:26:39'),(3,2,3,'2024-11-05 09:26:40','2024-11-05 09:26:40'),(4,2,4,'2024-11-05 09:26:40','2024-11-05 09:26:40'),(5,2,22,'2024-11-05 09:50:19','2024-11-05 09:50:19'),(7,8,2,'2024-11-05 11:57:24','2024-11-05 11:57:24'),(9,2,9,'2024-11-07 11:34:42','2024-11-07 11:34:42'),(10,2,10,'2024-11-07 11:34:44','2024-11-07 11:34:44'),(11,2,23,'2024-11-07 11:34:51','2024-11-07 11:34:51'),(12,2,21,'2024-11-07 11:34:54','2024-11-07 11:34:54'),(13,2,19,'2024-11-07 11:34:55','2024-11-07 11:34:55'),(14,2,20,'2024-11-07 11:34:56','2024-11-07 11:34:56'),(15,2,18,'2024-11-07 11:34:58','2024-11-07 11:34:58'),(16,2,17,'2024-11-07 11:35:00','2024-11-07 11:35:00'),(17,2,15,'2024-11-07 11:35:05','2024-11-07 11:35:05'),(18,2,16,'2024-11-07 11:35:07','2024-11-07 11:35:07'),(19,5,4,'2024-11-07 11:35:56','2024-11-07 11:35:56'),(20,5,5,'2024-11-07 11:35:57','2024-11-07 11:35:57'),(21,5,6,'2024-11-07 11:35:58','2024-11-07 11:35:58'),(22,5,7,'2024-11-07 11:35:59','2024-11-07 11:35:59'),(23,5,8,'2024-11-07 11:35:59','2024-11-07 11:35:59'),(25,5,22,'2024-11-07 11:36:17','2024-11-07 11:36:17'),(26,5,23,'2024-11-07 11:36:18','2024-11-07 11:36:18'),(27,4,4,'2024-11-07 11:42:31','2024-11-07 11:42:31'),(28,4,5,'2024-11-07 11:42:33','2024-11-07 11:42:33'),(29,4,8,'2024-11-07 11:42:35','2024-11-07 11:42:35'),(30,2,12,'2024-11-07 11:52:25','2024-11-07 11:52:25'),(31,2,13,'2024-11-07 11:52:27','2024-11-07 11:52:27'),(32,2,14,'2024-11-07 11:52:29','2024-11-07 11:52:29'),(33,8,1,'2024-11-07 13:55:17','2024-11-07 13:55:17'),(34,8,12,'2024-11-07 14:43:51','2024-11-07 14:43:51');
/*!40000 ALTER TABLE `ufcds_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `morada` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_user` enum('gestor','formador') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'formador',
  `estado` enum('ativo','inativo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ativo',
  `google_account` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Bruno','bruno@gmail.com','961165607','Porto','$2y$12$iHk8dHhD4gYIRPYIrg3PfekeZQclwzGOeJUchRVlzEzn6a92EXO3u',NULL,'gestor','ativo',NULL,NULL,'2024-10-30 00:02:46'),(2,'Vitor','vitor@gmail.com','961165609','Trofa','$2y$12$2Ze3I9b9bxeosdmNq7dZXec.5x94oPfzSfsMcY3aUBgy8ryIeFlay',NULL,'formador','ativo',NULL,NULL,'2024-11-07 11:20:38'),(3,'Ines','ines@gmail.com','961165607','Porto','$2y$12$0arS9YL448vkFnYFay4.YOcmDw.qTJmQevonsjxMUakMEFC.akx1W',NULL,'gestor','ativo',NULL,NULL,NULL),(4,'Sara Monteiro','sara@gmail.com','961165607','Porto','$2y$12$c2TnIAgRTgSkilJJd1XciugX4nNLpWVJ0rgfIgEAnMzsTvZ/OYXH2',NULL,'formador','ativo',NULL,NULL,NULL),(5,'Carlos Silva','carlos@gmail.com','961165607','Porto','$2y$12$5R/znj7cbzUn.QoZWqIRV.7HI4uBg9YNPZFbWSpF6th7JY.X0z4Iy',NULL,'formador','ativo',NULL,NULL,NULL),(6,'João','joao@gmail.com','961165607','Porto','$2y$12$T8ArvdQU7ua0IB/M2PKrjejryLhTR9mdDZqhsfThR9O/1XFrP/.LK',NULL,'formador','ativo',NULL,NULL,'2024-11-04 12:27:18'),(7,'Miguel','miguel@gmail.com','961165607','Portos','$2y$12$oWFun6H76ugd7CmECx6wXu7LzrkBb9W.Zs95p8iTGbQG6pUX8YF4C',NULL,'gestor','ativo',NULL,NULL,'2024-11-04 12:03:19'),(8,'Rita','rita@gmail.com','9112345678','Rua da Alegria, 1 Porto','$2y$12$QGFXdutu1i1/HemtxAtO.O.q.itEbIaZhKVCsC0520z7Vv3UeSQK.',NULL,'formador','ativo',NULL,NULL,'2024-11-07 14:41:28'),(9,'Rogério Fonseca','rogerio@gmail.com','912345678','Porto','$2y$12$sloxcuDMNAkLagdswQBKD.GqNOiWuaYkIbUjayDM5YCmiB1JxxSVu',NULL,'gestor','ativo',NULL,NULL,NULL),(10,'Pedro Couto','pedro@gmail.com','961165607','Esposende','$2y$12$qvf0F36nuWtSJiL75Xvsle/l3vzuwlUQDQQPjZLcV2c4.Z2tO3Mpy',NULL,'formador','ativo',NULL,NULL,'2024-11-07 12:50:06');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-07 16:52:52
