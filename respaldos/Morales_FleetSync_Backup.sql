-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: DBGESTIONVIAJES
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
-- Table structure for table `conductor`
--

DROP TABLE IF EXISTS `conductor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conductor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `licencia` varchar(50) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `licencia` (`licencia`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conductor`
--

LOCK TABLES `conductor` WRITE;
/*!40000 ALTER TABLE `conductor` DISABLE KEYS */;
INSERT INTO `conductor` VALUES (1,'José Ángel Galiano Arce','LIC-684117959','+34826100488'),(2,'Lupe Arnal Rojas','LIC-078362954','+34873 866 580'),(3,'Augusto Torres Pedro','LIC-620555319','+34825837182'),(4,'Aurelia Soria Conde','LIC-942732122','+34943 21 26 99'),(5,'Tatiana Soler Cantón','LIC-879244062','+34872 90 08 01'),(6,'Reyna Verdejo-Salazar','LIC-660452497','+34 803 221 522'),(7,'Arturo Ferrándiz Vila','LIC-789903556','+34972204176'),(8,'Maribel Portillo Aguilera','LIC-043305943','+34800 95 19 80'),(9,'Omar de Pinilla','LIC-380062841','+34927 80 70 24'),(10,'Paca Ocaña Miguel','LIC-099212616','+34 982 735 620'),(11,'Agustín Alsina-Carreras','LIC-749539190','+34972 63 82 93'),(12,'Ismael de Nogués','LIC-859755299','+34 875 53 20 79'),(13,'Jordana Aguiló Salom','LIC-025403208','+34880 89 33 56'),(14,'Agustina Vicente-Fernandez','LIC-155997803','+34 833399383'),(15,'Edmundo Arenas Alcalá','LIC-314365510','+34872 858 776');
/*!40000 ALTER TABLE `conductor` ENABLE KEYS */;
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
INSERT INTO `rutas` VALUES (1,'Ruta Madrid → Ciudad de México',40.4167820,-3.7035070,19.3207722,-99.1514678),(2,'Ruta Ciudad de México → Bogotá',19.3207722,-99.1514678,4.6533817,-74.0836331),(3,'Ruta Bogotá → Ciudad de México',4.6533817,-74.0836331,19.3207722,-99.1514678),(4,'Ruta Madrid → Guadalajara',40.4167820,-3.7035070,20.6720375,-103.3383960),(5,'Ruta Ciudad de México → Buenos Aires',19.3207722,-99.1514678,-34.6095579,-58.3887904),(6,'Ruta Buenos Aires → Santiago',-34.6095579,-58.3887904,-33.4376995,-70.6510671),(7,'Ruta Buenos Aires → Bogotá',-34.6095579,-58.3887904,4.6533817,-74.0836331),(8,'Ruta Sevilla → Santiago',37.3886303,-5.9953403,-33.4376995,-70.6510671),(9,'Ruta Bogotá → Barcelona',4.6533817,-74.0836331,41.3825802,2.1770730),(10,'Ruta Ciudad de México → Guadalajara',19.3207722,-99.1514678,20.6720375,-103.3383960),(11,'Ruta Bogotá → Madrid',4.6533817,-74.0836331,40.4167820,-3.7035070),(12,'Ruta Lima → Valencia',-12.0459808,-77.0305912,39.4697065,-0.3763353),(13,'Ruta Valencia → Madrid',39.4697065,-0.3763353,40.4167820,-3.7035070),(14,'Ruta Valencia → Lima',39.4697065,-0.3763353,-12.0459808,-77.0305912),(15,'Ruta Santiago → Madrid',-33.4376995,-70.6510671,40.4167820,-3.7035070),(16,'Ruta Valencia → Santiago',39.4697065,-0.3763353,-33.4376995,-70.6510671),(17,'Ruta Valencia → Santiago',39.4697065,-0.3763353,-33.4376995,-70.6510671),(18,'Ruta Madrid → Lima',40.4167820,-3.7035070,-12.0459808,-77.0305912),(19,'Ruta Bogotá → Buenos Aires',4.6533817,-74.0836331,-34.6095579,-58.3887904),(20,'Ruta Madrid → Sevilla',40.4167820,-3.7035070,37.3886303,-5.9953403),(21,'Ruta Barcelona → Guadalajara',41.3825802,2.1770730,20.6720375,-103.3383960),(22,'Ruta Lima → Ciudad de México',-12.0459808,-77.0305912,19.3207722,-99.1514678),(23,'Ruta Lima → Bogotá',-12.0459808,-77.0305912,4.6533817,-74.0836331),(24,'Ruta Madrid → Sevilla',40.4167820,-3.7035070,37.3886303,-5.9953403),(25,'Ruta Bogotá → Madrid',4.6533817,-74.0836331,40.4167820,-3.7035070),(26,'Ruta Lima → Guadalajara',-12.0459808,-77.0305912,20.6720375,-103.3383960),(27,'Ruta Valencia → Ciudad de México',39.4697065,-0.3763353,19.3207722,-99.1514678),(28,'Ruta Lima → Madrid',-12.0459808,-77.0305912,40.4167820,-3.7035070),(29,'Ruta Santiago → Ciudad de México',-33.4376995,-70.6510671,19.3207722,-99.1514678),(30,'Ruta Bogotá → Madrid',4.6533817,-74.0836331,40.4167820,-3.7035070),(31,'Ruta Guadalajara → Bogotá',20.6720375,-103.3383960,4.6533817,-74.0836331),(32,'Ruta Madrid → Barcelona',40.4167820,-3.7035070,41.3825802,2.1770730),(33,'Ruta Buenos Aires → Madrid',-34.6095579,-58.3887904,40.4167820,-3.7035070),(34,'Ruta Ciudad de México → Guadalajara',19.3207722,-99.1514678,20.6720375,-103.3383960),(35,'Ruta Santiago → Lima',-33.4376995,-70.6510671,-12.0459808,-77.0305912),(36,'Ruta Lima → Ciudad de México',-12.0459808,-77.0305912,19.3207722,-99.1514678),(37,'Ruta Bogotá → Madrid',4.6533817,-74.0836331,40.4167820,-3.7035070),(38,'Ruta Lima → Buenos Aires',-12.0459808,-77.0305912,-34.6095579,-58.3887904),(39,'Ruta Santiago → Guadalajara',-33.4376995,-70.6510671,20.6720375,-103.3383960),(40,'Ruta Guadalajara → Sevilla',20.6720375,-103.3383960,37.3886303,-5.9953403),(41,'Ruta Santiago → Bogotá',-33.4376995,-70.6510671,4.6533817,-74.0836331),(42,'Ruta Santiago → Madrid',-33.4376995,-70.6510671,40.4167820,-3.7035070),(43,'Ruta Sevilla → Guadalajara',37.3886303,-5.9953403,20.6720375,-103.3383960),(44,'Ruta Bogotá → Sevilla',4.6533817,-74.0836331,37.3886303,-5.9953403),(45,'Ruta Madrid → Guadalajara',40.4167820,-3.7035070,20.6720375,-103.3383960),(46,'Ruta Barcelona → Santiago',41.3825802,2.1770730,-33.4376995,-70.6510671),(47,'Ruta Sevilla → Madrid',37.3886303,-5.9953403,40.4167820,-3.7035070),(48,'Ruta Barcelona → Santiago',41.3825802,2.1770730,-33.4376995,-70.6510671),(49,'Ruta Madrid → Santiago',40.4167820,-3.7035070,-33.4376995,-70.6510671),(50,'Ruta Santiago → Ciudad de México',-33.4376995,-70.6510671,19.3207722,-99.1514678);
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
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Diana Cerezo Bertrán','arcoseveriano@example.org','+34902 634 155'),(2,'Fernanda de Tello','maria-cristinanieto@example.org','+34928 47 65 28'),(3,'Jose Luis Anaya Andrés','snebot@example.org','+34 743333514'),(4,'Olimpia Parra Rebollo','scamara@example.net','+34 884 95 97 68'),(5,'Edelmira Giralt Cantón','beltranlupita@example.com','+34 820 76 74 63'),(6,'Aureliano Torralba Cortes','teodosiocardona@example.net','+34 822149015'),(7,'Vicente Ávila Franco','isantiago@example.com','+34 880 625 044'),(8,'Claudia Puga Taboada','tarroyo@example.org','+34 930 013 145'),(9,'Mar Losa Río','rosa45@example.com','+34888 532 533'),(10,'Yésica Menéndez Lloret','maricelafigueras@example.net','+34 700 119 231'),(11,'Javier Heras Polo','vcordero@example.com','+34 941 17 74 49'),(12,'Carmina Gálvez Azcona','encarnita13@example.org','+34977057066'),(13,'Horacio Sarabia Ayllón','nandojodar@example.org','+34 822 27 49 06'),(14,'Onofre Bernardino Montenegro Riquelme','jagusti@example.org','+34705 809 542'),(15,'Norberto Barreda','psolsona@example.org','+34 979 35 74 94'),(16,'Margarita Naranjo Agustín','lagunaangela@example.net','+34949723358'),(17,'Oriana Sarabia','florenciavarela@example.org','+34 839 68 69 30'),(18,'Rosalva Daza Serra','isaura13@example.com','+34 917 37 54 29'),(19,'Anselmo Llopis','dbravo@example.org','+34806729203'),(20,'Odalys Goicoechea Galan','vianaeutimio@example.org','+34821363733'),(21,'Cloe Victoria Menéndez Rius','adelina65@example.com','+34988 460 331'),(22,'Yago Falcó Barco','campilloreynaldo@example.org','+34 945841183'),(23,'Juana Reig','hcadenas@example.org','+34943 733 585'),(24,'Erasmo Zabaleta Jordá','msantos@example.net','+34876 69 63 35'),(25,'Baudelio Font-Azorin','gaspar93@example.org','+34 973113576'),(26,'Hernando Roldán Bueno','jcompany@example.com','+34 956 845 867'),(27,'Tatiana Vega Morán','montoyalino@example.com','+34 923 46 36 20'),(28,'Jose Manuel Marcelo Sanz Méndez','alberto61@example.net','+34901 485 802'),(29,'Felipa Sola Alberto','adanjuan-carlos@example.com','+34 876 361 417'),(30,'Dorotea Merino Gascón','perlitaescudero@example.com','+34 946361991'),(31,'Eric Onofre Anguita Ayala','epiquer@example.org','+34 825126513'),(32,'Reina Carpio Alberto','violeta36@example.org','+34881455592'),(33,'Florencio Martí Báez','kfolch@example.com','+34972 69 00 41'),(34,'Isabel Acuña Casado','angelespastor@example.org','+34 937593518'),(35,'Fortunato Pelayo Artigas','alejomulet@example.net','+34 710 290 437'),(36,'Nilda Nogués Fajardo','fausto05@example.com','+34 825334909'),(37,'Cristina Ponce Abad','inigocasal@example.com','+34 883402689'),(38,'Fito Herrera Rios','carboeufemia@example.com','+34 972 10 39 81'),(39,'Obdulia Cámara Alcántara','espejoadriana@example.org','+34881 64 28 07'),(40,'Tiburcio Sanchez Roman','lpujol@example.com','+34 883636532'),(41,'Griselda Tirado Rosselló','sergio66@example.net','+34 803436591'),(42,'Ciríaco Cid-Sedano','castellomaria-teresa@example.org','+34950 03 30 26'),(43,'Águeda Cerdán Manrique','ngil@example.org','+34806 52 97 93'),(44,'Fanny Pastor Medina','anselmobravo@example.net','+34 978 810 331'),(45,'Humberto Corbacho-Vázquez','mateo11@example.net','+34 843885861'),(46,'Evangelina Guardia Gaya','avalles@example.com','+34 823 081 031'),(47,'Palmira Luz Cobos','arevalomartina@example.org','+34 928 04 12 92'),(48,'Espiridión Casado','lilia21@example.org','+34879801054'),(49,'José Ángel Ledesma Carbajo','mirjose-manuel@example.org','+34 800 97 53 03'),(50,'Gaspar Calderón-Tena','calvosara@example.net','+34 978 909 876');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehiculo`
--

DROP TABLE IF EXISTS `vehiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patente` varchar(20) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `capacidad_kg` decimal(8,2) NOT NULL,
  `estado` enum('activo','mantenimiento','inactivo') DEFAULT 'activo',
  PRIMARY KEY (`id`),
  UNIQUE KEY `patente` (`patente`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculo`
--

LOCK TABLES `vehiculo` WRITE;
/*!40000 ALTER TABLE `vehiculo` DISABLE KEYS */;
INSERT INTO `vehiculo` VALUES (1,'CA27HL','Mercedes NPR',6437.18,'activo'),(2,'JQ31IF','Scania Actros',3428.21,'activo'),(3,'DB14DC','Scania FMX',10522.75,'activo'),(4,'WG40LR','Volvo Actros',5721.34,'activo'),(5,'PP97NW','Mercedes R450',6170.82,'activo'),(6,'DA26LY','Scania NPR',10675.89,'activo'),(7,'CP38GT','Isuzu FMX',6597.83,'activo'),(8,'SA53KC','Isuzu NPR',6282.99,'activo'),(9,'WM33RQ','Scania R450',11945.49,'activo'),(10,'JE92ZD','Volvo FMX',5503.73,'activo'),(11,'BN78NI','Volvo R450',11097.86,'activo'),(12,'HF53YK','Isuzu FMX',11579.40,'activo'),(13,'LB09PE','Scania R450',7667.52,'activo'),(14,'QI74HH','Volvo R450',9148.42,'activo'),(15,'CV28IA','Isuzu NPR',3000.84,'activo');
/*!40000 ALTER TABLE `vehiculo` ENABLE KEYS */;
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
  `vehiculo_id` int NOT NULL,
  `conductor_id` int NOT NULL,
  `fecha_salida` datetime NOT NULL,
  `fecha_llegada` datetime DEFAULT NULL,
  `estado` enum('pendiente','en_curso','completado','cancelado') DEFAULT 'pendiente',
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `ruta_id` (`ruta_id`),
  KEY `vehiculo_id` (`vehiculo_id`),
  KEY `conductor_id` (`conductor_id`),
  CONSTRAINT `viaje_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_2` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_3` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculo` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `viaje_ibfk_4` FOREIGN KEY (`conductor_id`) REFERENCES `conductor` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `viaje`
--

LOCK TABLES `viaje` WRITE;
/*!40000 ALTER TABLE `viaje` DISABLE KEYS */;
INSERT INTO `viaje` VALUES (1,1,1,6,1,'2026-06-09 13:22:52','2026-06-13 13:22:52','completado'),(2,2,2,11,6,'2026-06-09 13:23:50','2026-06-10 13:23:50','en_curso'),(3,3,3,15,1,'2026-06-09 13:24:05','2026-06-10 13:24:05','en_curso'),(4,4,4,5,11,'2026-06-09 13:24:16','2026-06-13 13:24:16','en_curso'),(5,5,5,12,14,'2026-06-09 13:23:03','2026-06-10 13:23:03','en_curso'),(6,6,6,13,13,'2026-06-09 13:23:44','2026-06-13 13:23:44','en_curso'),(7,7,7,13,12,'2026-06-09 13:23:38','2026-06-11 13:23:38','completado'),(8,8,8,12,10,'2026-06-09 13:23:06','2026-06-13 13:23:06','en_curso'),(9,9,9,11,10,'2026-06-09 13:22:51','2026-06-13 13:22:51','en_curso'),(10,10,10,15,3,'2026-06-09 13:24:11','2026-06-10 13:24:11','completado'),(11,11,11,14,9,'2026-06-09 13:23:33','2026-06-13 13:23:33','pendiente'),(12,12,12,5,10,'2026-06-09 13:24:07','2026-06-10 13:24:07','en_curso'),(13,13,13,15,13,'2026-06-09 13:23:22','2026-06-11 13:23:22','completado'),(14,14,14,12,8,'2026-06-09 13:23:57','2026-06-12 13:23:57','completado'),(15,15,15,1,7,'2026-06-09 13:22:33','2026-06-10 13:22:33','completado'),(16,16,16,2,15,'2026-06-09 13:24:23','2026-06-11 13:24:23','completado'),(17,17,17,3,15,'2026-06-09 13:23:16','2026-06-11 13:23:16','completado'),(18,18,18,11,1,'2026-06-09 13:23:44','2026-06-13 13:23:44','completado'),(19,19,19,15,2,'2026-06-09 13:24:14','2026-06-10 13:24:14','completado'),(20,20,20,15,12,'2026-06-09 13:22:55','2026-06-10 13:22:55','completado'),(21,21,21,11,3,'2026-06-09 13:22:53','2026-06-10 13:22:53','pendiente'),(22,22,22,8,8,'2026-06-09 13:22:51','2026-06-10 13:22:51','pendiente'),(23,23,23,8,13,'2026-06-09 13:22:37','2026-06-12 13:22:37','completado'),(24,24,24,14,6,'2026-06-09 13:23:37','2026-06-10 13:23:37','en_curso'),(25,25,25,7,10,'2026-06-09 13:22:45','2026-06-13 13:22:45','en_curso'),(26,26,26,3,14,'2026-06-09 13:24:25','2026-06-12 13:24:25','pendiente'),(27,27,27,6,14,'2026-06-09 13:23:01','2026-06-10 13:23:01','en_curso'),(28,28,28,13,12,'2026-06-09 13:24:25','2026-06-11 13:24:25','pendiente'),(29,29,29,6,7,'2026-06-09 13:23:48','2026-06-12 13:23:48','pendiente'),(30,30,30,7,1,'2026-06-09 13:22:26','2026-06-10 13:22:26','completado'),(31,31,31,6,6,'2026-06-09 13:23:15','2026-06-13 13:23:15','completado'),(32,32,32,9,2,'2026-06-09 13:22:35','2026-06-11 13:22:35','en_curso'),(33,33,33,9,1,'2026-06-09 13:23:10','2026-06-11 13:23:10','completado'),(34,34,34,10,6,'2026-06-09 13:23:19','2026-06-10 13:23:19','completado'),(35,35,35,12,14,'2026-06-09 13:24:21','2026-06-12 13:24:21','en_curso'),(36,36,36,12,9,'2026-06-09 13:23:25','2026-06-12 13:23:25','completado'),(37,37,37,4,10,'2026-06-09 13:23:51','2026-06-12 13:23:51','pendiente'),(38,38,38,5,9,'2026-06-09 13:23:37','2026-06-11 13:23:37','en_curso'),(39,39,39,8,7,'2026-06-09 13:23:22','2026-06-11 13:23:22','pendiente'),(40,40,40,13,5,'2026-06-09 13:22:27','2026-06-13 13:22:27','pendiente'),(41,41,41,12,6,'2026-06-09 13:23:09','2026-06-12 13:23:09','en_curso'),(42,42,42,1,6,'2026-06-09 13:22:30','2026-06-11 13:22:30','completado'),(43,43,43,15,7,'2026-06-09 13:23:17','2026-06-10 13:23:17','completado'),(44,44,44,13,12,'2026-06-09 13:23:38','2026-06-13 13:23:38','en_curso'),(45,45,45,9,3,'2026-06-09 13:23:09','2026-06-13 13:23:09','completado'),(46,46,46,8,8,'2026-06-09 13:22:58','2026-06-11 13:22:58','en_curso'),(47,47,47,8,15,'2026-06-09 13:24:02','2026-06-10 13:24:02','en_curso'),(48,48,48,4,12,'2026-06-09 13:22:45','2026-06-11 13:22:45','pendiente'),(49,49,49,1,5,'2026-06-09 13:24:17','2026-06-12 13:24:17','completado'),(50,50,50,11,14,'2026-06-09 13:24:00','2026-06-10 13:24:00','completado');
/*!40000 ALTER TABLE `viaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'DBGESTIONVIAJES'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-09 20:24:45
