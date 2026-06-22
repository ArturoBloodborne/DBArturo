-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: fleetsync
-- ------------------------------------------------------
-- Server version	8.0.46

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

--
-- Table structure for table `historial_estados`
--

DROP TABLE IF EXISTS `historial_estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_estados` (
  `id` int NOT NULL AUTO_INCREMENT,
  `viaje_id` int NOT NULL,
  `estado_anterior` varchar(20) DEFAULT NULL,
  `estado_nuevo` varchar(20) NOT NULL,
  `fecha_cambio` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `viaje_id` (`viaje_id`),
  CONSTRAINT `historial_estados_ibfk_1` FOREIGN KEY (`viaje_id`) REFERENCES `viaje` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_estados`
--

LOCK TABLES `historial_estados` WRITE;
/*!40000 ALTER TABLE `historial_estados` DISABLE KEYS */;
INSERT INTO `historial_estados` VALUES (1,1,NULL,'pendiente','2026-06-09 06:28:23'),(2,1,'pendiente','en_curso','2026-06-09 06:28:23'),(3,2,NULL,'pendiente','2026-06-09 06:28:23'),(4,2,'pendiente','fallido','2026-06-09 06:28:23'),(5,3,NULL,'pendiente','2026-06-09 06:28:24'),(6,3,'pendiente','en_curso','2026-06-09 06:28:24'),(7,4,NULL,'pendiente','2026-06-09 06:28:24'),(8,5,NULL,'pendiente','2026-06-09 06:28:24'),(9,5,'pendiente','fallido','2026-06-09 06:28:24'),(10,6,NULL,'pendiente','2026-06-09 06:28:24'),(11,6,'pendiente','en_curso','2026-06-09 06:28:24'),(12,7,NULL,'pendiente','2026-06-09 06:28:24'),(13,8,NULL,'pendiente','2026-06-09 06:28:24'),(14,8,'pendiente','fallido','2026-06-09 06:28:24'),(15,9,NULL,'pendiente','2026-06-09 06:28:24'),(16,9,'pendiente','completado','2026-06-09 06:28:24'),(17,10,NULL,'pendiente','2026-06-09 06:28:24'),(18,10,'pendiente','en_curso','2026-06-09 06:28:24'),(19,11,NULL,'pendiente','2026-06-09 06:28:24'),(20,11,'pendiente','en_curso','2026-06-09 06:28:24'),(21,12,NULL,'pendiente','2026-06-09 06:28:24'),(22,12,'pendiente','fallido','2026-06-09 06:28:24'),(23,13,NULL,'pendiente','2026-06-09 06:28:24'),(24,13,'pendiente','fallido','2026-06-09 06:28:24'),(25,14,NULL,'pendiente','2026-06-09 06:28:24'),(26,15,NULL,'pendiente','2026-06-09 06:28:24'),(27,15,'pendiente','fallido','2026-06-09 06:28:24'),(28,16,NULL,'pendiente','2026-06-09 06:28:24'),(29,16,'pendiente','en_curso','2026-06-09 06:28:24'),(30,17,NULL,'pendiente','2026-06-09 06:28:24'),(31,17,'pendiente','en_curso','2026-06-09 06:28:24'),(32,18,NULL,'pendiente','2026-06-09 06:28:24'),(33,18,'pendiente','completado','2026-06-09 06:28:24'),(34,19,NULL,'pendiente','2026-06-09 06:28:24'),(35,20,NULL,'pendiente','2026-06-09 06:28:24'),(36,21,NULL,'pendiente','2026-06-09 06:28:24'),(37,21,'pendiente','completado','2026-06-09 06:28:24'),(38,22,NULL,'pendiente','2026-06-09 06:28:24'),(39,22,'pendiente','completado','2026-06-09 06:28:24'),(40,23,NULL,'pendiente','2026-06-09 06:28:24'),(41,23,'pendiente','fallido','2026-06-09 06:28:24'),(42,24,NULL,'pendiente','2026-06-09 06:28:24'),(43,24,'pendiente','completado','2026-06-09 06:28:24'),(44,25,NULL,'pendiente','2026-06-09 06:28:24'),(45,25,'pendiente','en_curso','2026-06-09 06:28:24'),(46,26,NULL,'pendiente','2026-06-09 06:28:24'),(47,26,'pendiente','fallido','2026-06-09 06:28:24'),(48,27,NULL,'pendiente','2026-06-09 06:28:24'),(49,27,'pendiente','fallido','2026-06-09 06:28:24'),(50,28,NULL,'pendiente','2026-06-09 06:28:24'),(51,28,'pendiente','en_curso','2026-06-09 06:28:24'),(52,29,NULL,'pendiente','2026-06-09 06:28:24'),(53,29,'pendiente','completado','2026-06-09 06:28:24'),(54,30,NULL,'pendiente','2026-06-09 06:28:24'),(55,30,'pendiente','fallido','2026-06-09 06:28:24'),(56,31,NULL,'pendiente','2026-06-09 06:28:24'),(57,31,'pendiente','en_curso','2026-06-09 06:28:24'),(58,32,NULL,'pendiente','2026-06-09 06:28:25'),(59,32,'pendiente','completado','2026-06-09 06:28:25'),(60,33,NULL,'pendiente','2026-06-09 06:28:25'),(61,33,'pendiente','fallido','2026-06-09 06:28:25'),(62,34,NULL,'pendiente','2026-06-09 06:28:25'),(63,34,'pendiente','en_curso','2026-06-09 06:28:25'),(64,35,NULL,'pendiente','2026-06-09 06:28:25'),(65,35,'pendiente','fallido','2026-06-09 06:28:25'),(66,36,NULL,'pendiente','2026-06-09 06:28:25'),(67,36,'pendiente','completado','2026-06-09 06:28:25'),(68,37,NULL,'pendiente','2026-06-09 06:28:25'),(69,37,'pendiente','en_curso','2026-06-09 06:28:25'),(70,38,NULL,'pendiente','2026-06-09 06:28:25'),(71,39,NULL,'pendiente','2026-06-09 06:28:25'),(72,39,'pendiente','en_curso','2026-06-09 06:28:25'),(73,40,NULL,'pendiente','2026-06-09 06:28:25'),(74,40,'pendiente','completado','2026-06-09 06:28:25'),(75,41,NULL,'pendiente','2026-06-09 06:28:25'),(76,41,'pendiente','en_curso','2026-06-09 06:28:25'),(77,42,NULL,'pendiente','2026-06-09 06:28:25'),(78,42,'pendiente','fallido','2026-06-09 06:28:25'),(79,43,NULL,'pendiente','2026-06-09 06:28:25'),(80,43,'pendiente','fallido','2026-06-09 06:28:25'),(81,44,NULL,'pendiente','2026-06-09 06:28:25'),(82,44,'pendiente','completado','2026-06-09 06:28:25'),(83,45,NULL,'pendiente','2026-06-09 06:28:25'),(84,45,'pendiente','completado','2026-06-09 06:28:25'),(85,46,NULL,'pendiente','2026-06-09 06:28:25'),(86,46,'pendiente','fallido','2026-06-09 06:28:25'),(87,47,NULL,'pendiente','2026-06-09 06:28:25'),(88,47,'pendiente','fallido','2026-06-09 06:28:25'),(89,48,NULL,'pendiente','2026-06-09 06:28:25'),(90,48,'pendiente','en_curso','2026-06-09 06:28:25'),(91,49,NULL,'pendiente','2026-06-09 06:28:25'),(92,49,'pendiente','fallido','2026-06-09 06:28:25'),(93,50,NULL,'pendiente','2026-06-09 06:28:25');
/*!40000 ALTER TABLE `historial_estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rutas`
--

DROP TABLE IF EXISTS `rutas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rutas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `origen_lat` decimal(10,7) NOT NULL,
  `origen_lon` decimal(10,7) NOT NULL,
  `destino_lat` decimal(10,7) NOT NULL,
  `destino_lon` decimal(10,7) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rutas`
--

LOCK TABLES `rutas` WRITE;
/*!40000 ALTER TABLE `rutas` DISABLE KEYS */;
INSERT INTO `rutas` VALUES (1,'Ruta Sevilla → Madrid',37.3886303,-5.9953403,40.4167820,-3.7035070),(2,'Ruta Ciudad de México → Sevilla',19.3207722,-99.1514678,37.3886303,-5.9953403),(3,'Ruta Santiago → Buenos Aires',-33.4376995,-70.6510671,-34.6095579,-58.3887904),(4,'Ruta Sevilla → Buenos Aires',37.3886303,-5.9953403,-34.6095579,-58.3887904),(5,'Ruta Madrid → Barcelona',40.4167820,-3.7035070,41.3825802,2.1770730),(6,'Ruta Barcelona → Madrid',41.3825802,2.1770730,40.4167820,-3.7035070),(7,'Ruta Madrid → Ciudad de México',40.4167820,-3.7035070,19.3207722,-99.1514678),(8,'Ruta Ciudad de México → Barcelona',19.3207722,-99.1514678,41.3825802,2.1770730),(9,'Ruta Ciudad de México → Barcelona',19.3207722,-99.1514678,41.3825802,2.1770730),(10,'Ruta Ciudad de México → Barcelona',19.3207722,-99.1514678,41.3825802,2.1770730),(11,'Ruta Ciudad de México → Santiago',19.3207722,-99.1514678,-33.4376995,-70.6510671),(12,'Ruta Ciudad de México → Sevilla',19.3207722,-99.1514678,37.3886303,-5.9953403),(13,'Ruta Madrid → Buenos Aires',40.4167820,-3.7035070,-34.6095579,-58.3887904),(14,'Ruta Madrid → Barcelona',40.4167820,-3.7035070,41.3825802,2.1770730),(15,'Ruta Buenos Aires → Ciudad de México',-34.6095579,-58.3887904,19.3207722,-99.1514678),(16,'Ruta Sevilla → Ciudad de México',37.3886303,-5.9953403,19.3207722,-99.1514678),(17,'Ruta Santiago → Sevilla',-33.4376995,-70.6510671,37.3886303,-5.9953403),(18,'Ruta Buenos Aires → Ciudad de México',-34.6095579,-58.3887904,19.3207722,-99.1514678),(19,'Ruta Barcelona → Buenos Aires',41.3825802,2.1770730,-34.6095579,-58.3887904),(20,'Ruta Buenos Aires → Barcelona',-34.6095579,-58.3887904,41.3825802,2.1770730),(21,'Ruta Santiago → Madrid',-33.4376995,-70.6510671,40.4167820,-3.7035070),(22,'Ruta Sevilla → Madrid',37.3886303,-5.9953403,40.4167820,-3.7035070),(23,'Ruta Sevilla → Santiago',37.3886303,-5.9953403,-33.4376995,-70.6510671),(24,'Ruta Buenos Aires → Sevilla',-34.6095579,-58.3887904,37.3886303,-5.9953403),(25,'Ruta Barcelona → Madrid',41.3825802,2.1770730,40.4167820,-3.7035070),(26,'Ruta Sevilla → Buenos Aires',37.3886303,-5.9953403,-34.6095579,-58.3887904),(27,'Ruta Ciudad de México → Buenos Aires',19.3207722,-99.1514678,-34.6095579,-58.3887904),(28,'Ruta Ciudad de México → Madrid',19.3207722,-99.1514678,40.4167820,-3.7035070),(29,'Ruta Ciudad de México → Barcelona',19.3207722,-99.1514678,41.3825802,2.1770730),(30,'Ruta Madrid → Barcelona',40.4167820,-3.7035070,41.3825802,2.1770730),(31,'Ruta Ciudad de México → Buenos Aires',19.3207722,-99.1514678,-34.6095579,-58.3887904),(32,'Ruta Barcelona → Buenos Aires',41.3825802,2.1770730,-34.6095579,-58.3887904),(33,'Ruta Sevilla → Madrid',37.3886303,-5.9953403,40.4167820,-3.7035070),(34,'Ruta Santiago → Buenos Aires',-33.4376995,-70.6510671,-34.6095579,-58.3887904),(35,'Ruta Buenos Aires → Madrid',-34.6095579,-58.3887904,40.4167820,-3.7035070),(36,'Ruta Sevilla → Barcelona',37.3886303,-5.9953403,41.3825802,2.1770730),(37,'Ruta Sevilla → Buenos Aires',37.3886303,-5.9953403,-34.6095579,-58.3887904),(38,'Ruta Madrid → Ciudad de México',40.4167820,-3.7035070,19.3207722,-99.1514678),(39,'Ruta Barcelona → Ciudad de México',41.3825802,2.1770730,19.3207722,-99.1514678),(40,'Ruta Barcelona → Sevilla',41.3825802,2.1770730,37.3886303,-5.9953403),(41,'Ruta Sevilla → Santiago',37.3886303,-5.9953403,-33.4376995,-70.6510671),(42,'Ruta Barcelona → Santiago',41.3825802,2.1770730,-33.4376995,-70.6510671),(43,'Ruta Madrid → Santiago',40.4167820,-3.7035070,-33.4376995,-70.6510671),(44,'Ruta Madrid → Santiago',40.4167820,-3.7035070,-33.4376995,-70.6510671),(45,'Ruta Ciudad de México → Santiago',19.3207722,-99.1514678,-33.4376995,-70.6510671),(46,'Ruta Santiago → Sevilla',-33.4376995,-70.6510671,37.3886303,-5.9953403),(47,'Ruta Buenos Aires → Madrid',-34.6095579,-58.3887904,40.4167820,-3.7035070),(48,'Ruta Sevilla → Santiago',37.3886303,-5.9953403,-33.4376995,-70.6510671),(49,'Ruta Barcelona → Santiago',41.3825802,2.1770730,-33.4376995,-70.6510671),(50,'Ruta Sevilla → Barcelona',37.3886303,-5.9953403,41.3825802,2.1770730);
/*!40000 ALTER TABLE `rutas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Emilia Barraza Vargas','pabongeronimo@example.com','(709)648-0600',1),(2,'Perla Cabrera Alvarez','dolores69@example.org','(055)125-6569',1),(3,'Francisco Javier Gamez Rubio','bquezada@example.net','1-142-913-6008x8825',1),(4,'Patricio Modesto Merino','victortello@example.com','1-234-852-8093x8541',1),(5,'Lic. Manuel Ochoa','habrego@example.net','1-304-429-1324x073',1),(6,'Cynthia Casanova Zepeda','abelardo11@example.net','(305)168-2851',1),(7,'José Eduardo Franco Alvarez','alfonso14@example.net','141.772.7843',1),(8,'Sra. María Luisa Arreola','juradoteresa@example.org','1-632-963-9246',1),(9,'Gregorio René Sierra','patriciomata@example.net','(954)797-8043x48412',1),(10,'Dra. Vanesa Sarabia','guillerminaguajardo@example.net','+42(2)3232987906',1),(11,'Guadalupe Sara Toledo','ceballosomar@example.com','238-434-1547',1),(12,'Abel Mejía','ortizsalma@example.org','04177430318',1),(13,'Luis Manuel Jáquez Malave','barriosignacio@example.com','341-124-0260',1),(14,'Ing. Zeferino Gamez','pichardoines@example.org','697-459-0777x9861',1),(15,'Lic. Sessa Esquivel','amalia71@example.net','811-208-1512x351',1),(16,'Claudio Espinosa Vázquez','olveraolga@example.net','(154)721-0662',1),(17,'Aurelio Sáenz Nazario','gallegossalma@example.org','(666)873-6348x038',1),(18,'Julia Gil','villalobosfrancisca@example.net','(111)583-9473x669',1),(19,'Fernando Arteaga','armasemilio@example.net','(859)917-0593',1),(20,'Dr. José Carlos Rubio','luis09@example.org','1-491-583-0858',1),(21,'Catalina Rivero Vélez','icasas@example.org','(986)367-6881',1),(22,'Jos Muñoz','corralesrufino@example.net','01316532530',1),(23,'Gerónimo Ruiz Lemus','adela99@example.com','1-832-458-5836',1),(24,'José Carlos Cervantes','saramenchaca@example.net','04470646565',1),(25,'María del Carmen Berta Vanegas Portillo','ortizluis@example.com','496-045-3702x83337',1),(26,'Srita. Cristina Romo','riojasraul@example.org','00882371774',1),(27,'Ariadna Isabel Pizarro de Jesús','modestomiranda@example.org','935-641-5219',1),(28,'Leonel Óliver Méndez','ramonpedro@example.org','+97(1)3500396048',1),(29,'Yolanda Elena Espinoza Lovato','escalantediana@example.net','238-776-6778',1),(30,'Adela Gloria Valdez','renato25@example.org','371.674.6164x663',1),(31,'Itzel Cristina Campos Casares','glaboy@example.net','992.486.8580x3416',1),(32,'Sara Arroyo','galarzajorge@example.net','(742)265-6972',1),(33,'José Mascareñas','modestoperea@example.net','03065112671',1),(34,'Sr. Homero Núñez','dayala@example.net','1-852-404-1898',1),(35,'Inés Jiménez','valenciamauro@example.org','652-465-8629x42464',1),(36,'Paulina Gabriela Arreola','gapodaca@example.org','1-634-026-5720x3413',1),(37,'Alfonso Acevedo Laboy','wcanales@example.net','789.358.0320x9289',1),(38,'Ivonne Quiroz Orosco','mariorobles@example.org','1-637-940-5777x89767',1),(39,'Gabino Adame','vegapatricio@example.net','510.928.7172',1),(40,'Amelia Catalina Moya','zholguin@example.net','1-592-091-2039',1),(41,'Fidel Cazares Yáñez','juanamontenegro@example.com','905.432.9443',1),(42,'María Luisa Bueno Henríquez','falonzo@example.net','923-159-0873',1),(43,'Ernesto Marín','camilanavarrete@example.org','1-888-556-1503x824',1),(44,'Mauricio Villarreal Arce','abelardo67@example.org','04290173685',1),(45,'Alberto Candelaria Gamboa','avilasilvia@example.com','+95(0)4722449405',1),(46,'Estefanía Meraz','corraleslorenzo@example.com','(221)204-7024',1),(47,'Soledad Esther Galván','wilfridosalazar@example.net','623-819-5617x501',1),(48,'Rocío Alonso','jose-luis85@example.net','678-391-4196',1),(49,'Bianca Ivonne Curiel Herrera','vpalomino@example.com','03852392802',1),(50,'Dr. Samuel Almaraz','bdavila@example.org','615-751-3906x60344',1);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehiculos`
--

DROP TABLE IF EXISTS `vehiculos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patente_placa` varchar(15) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `capacidad_kg` decimal(6,2) NOT NULL,
  `usuario_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patente_placa` (`patente_placa`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `vehiculos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculos`
--

LOCK TABLES `vehiculos` WRITE;
/*!40000 ALTER TABLE `vehiculos` DISABLE KEYS */;
INSERT INTO `vehiculos` VALUES (1,'PB 66521','Nissan NV2500',1252.77,7),(2,'DPC-2776','Mercedes Sprinter',3226.35,18),(3,'752 PJJ','Mercedes Sprinter',3400.93,6),(4,'9Y QL932','Mercedes Sprinter',1547.15,NULL),(5,'BYA 821','Nissan NV2500',1443.04,5),(6,'CSZ-7301','Mercedes Sprinter',1030.48,41),(7,'HZ 59608','Nissan NV2500',892.41,39),(8,'2QVY 38','Ford Transit',1747.68,33),(9,'5-93452','Ford Transit',1016.33,46),(10,'181-LGJB','Nissan NV2500',1539.64,9),(11,'74Y-XSTL','Nissan NV2500',3212.61,NULL),(12,'54SM353','Mercedes Sprinter',3196.08,2),(13,'641-LRP','Chevrolet Isuzu',1208.11,10),(14,'LPV 612','Chevrolet Isuzu',2969.85,17),(15,'75E JA8','Mercedes Sprinter',2822.03,13),(16,'VUR-080','Mercedes Sprinter',2302.28,11),(17,'HDD 854','Mercedes Sprinter',1782.36,NULL),(18,'996-YCNA','Mercedes Sprinter',1524.18,NULL),(19,'7M 0960V','Nissan NV2500',1931.24,23),(20,'6GW6306','Ford Transit',2179.94,16);
/*!40000 ALTER TABLE `vehiculos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `viaje`
--

DROP TABLE IF EXISTS `viaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `viaje` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `ruta_id` int NOT NULL,
  `vehiculo_id` int DEFAULT NULL,
  `fecha_salida` datetime NOT NULL,
  `fecha_llegada` datetime DEFAULT NULL,
  `estado` enum('pendiente','en_curso','completado','fallido') DEFAULT 'pendiente',
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `ruta_id` (`ruta_id`),
  KEY `vehiculo_id` (`vehiculo_id`),
  CONSTRAINT `viaje_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_2` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_3` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `viaje`
--

LOCK TABLES `viaje` WRITE;
/*!40000 ALTER TABLE `viaje` DISABLE KEYS */;
INSERT INTO `viaje` VALUES (1,1,1,10,'2026-06-08 23:26:06',NULL,'en_curso'),(2,2,2,18,'2026-06-08 23:23:08',NULL,'fallido'),(3,3,3,8,'2026-06-08 23:27:06',NULL,'en_curso'),(4,4,4,9,'2026-06-08 23:28:01',NULL,'pendiente'),(5,5,5,2,'2026-06-08 23:26:54',NULL,'fallido'),(6,6,6,5,'2026-06-08 23:26:24',NULL,'en_curso'),(7,7,7,12,'2026-06-08 23:27:05',NULL,'pendiente'),(8,8,8,18,'2026-06-08 23:23:27',NULL,'fallido'),(9,9,9,2,'2026-06-08 23:23:42','2026-06-09 09:23:42','completado'),(10,10,10,15,'2026-06-08 23:26:42',NULL,'en_curso'),(11,11,11,20,'2026-06-08 23:24:56',NULL,'en_curso'),(12,12,12,9,'2026-06-08 23:27:51',NULL,'fallido'),(13,13,13,11,'2026-06-08 23:23:03',NULL,'fallido'),(14,14,14,12,'2026-06-08 23:27:27',NULL,'pendiente'),(15,15,15,18,'2026-06-08 23:25:21',NULL,'fallido'),(16,16,16,3,'2026-06-08 23:23:04',NULL,'en_curso'),(17,17,17,7,'2026-06-08 23:24:23',NULL,'en_curso'),(18,18,18,1,'2026-06-08 23:24:28','2026-06-09 03:24:28','completado'),(19,19,19,10,'2026-06-08 23:25:27',NULL,'pendiente'),(20,20,20,2,'2026-06-08 23:23:07',NULL,'pendiente'),(21,21,21,7,'2026-06-08 23:26:32','2026-06-09 05:26:32','completado'),(22,22,22,8,'2026-06-08 23:27:16','2026-06-09 05:27:16','completado'),(23,23,23,11,'2026-06-08 23:26:21',NULL,'fallido'),(24,24,24,5,'2026-06-08 23:28:06','2026-06-09 02:28:06','completado'),(25,25,25,15,'2026-06-08 23:27:02',NULL,'en_curso'),(26,26,26,4,'2026-06-08 23:27:16',NULL,'fallido'),(27,27,27,11,'2026-06-08 23:23:11',NULL,'fallido'),(28,28,28,11,'2026-06-08 23:27:16',NULL,'en_curso'),(29,29,29,4,'2026-06-08 23:26:58','2026-06-09 10:26:58','completado'),(30,30,30,1,'2026-06-08 23:22:39',NULL,'fallido'),(31,31,31,4,'2026-06-08 23:23:47',NULL,'en_curso'),(32,32,32,15,'2026-06-08 23:24:22','2026-06-09 08:24:22','completado'),(33,33,33,8,'2026-06-08 23:25:37',NULL,'fallido'),(34,34,34,12,'2026-06-08 23:28:20',NULL,'en_curso'),(35,35,35,20,'2026-06-08 23:28:11',NULL,'fallido'),(36,36,36,16,'2026-06-08 23:26:36','2026-06-09 10:26:36','completado'),(37,37,37,8,'2026-06-08 23:24:17',NULL,'en_curso'),(38,38,38,20,'2026-06-08 23:23:36',NULL,'pendiente'),(39,39,39,15,'2026-06-08 23:26:59',NULL,'en_curso'),(40,40,40,10,'2026-06-08 23:25:26','2026-06-09 02:25:26','completado'),(41,41,41,4,'2026-06-08 23:26:38',NULL,'en_curso'),(42,42,42,19,'2026-06-08 23:27:19',NULL,'fallido'),(43,43,43,1,'2026-06-08 23:22:53',NULL,'fallido'),(44,44,44,14,'2026-06-08 23:25:04','2026-06-09 11:25:04','completado'),(45,45,45,4,'2026-06-08 23:27:07','2026-06-09 02:27:07','completado'),(46,46,46,19,'2026-06-08 23:25:38',NULL,'fallido'),(47,47,47,10,'2026-06-08 23:25:46',NULL,'fallido'),(48,48,48,8,'2026-06-08 23:28:06',NULL,'en_curso'),(49,49,49,20,'2026-06-08 23:27:52',NULL,'fallido'),(50,50,50,17,'2026-06-08 23:26:18',NULL,'pendiente');
/*!40000 ALTER TABLE `viaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'fleetsync'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-09  6:28:37
