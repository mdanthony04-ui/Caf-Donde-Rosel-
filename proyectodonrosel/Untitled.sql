CREATE DATABASE  IF NOT EXISTS `proyectodonrosel` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `proyectodonrosel`;
-- MySQL dump 10.13  Distrib 8.0.45, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: proyectodonrosel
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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'ff5d7a58-ffb0-11f0-87a2-683efe404494:1-1798';

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Café'),(2,'Cacao');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_ventas`
--

DROP TABLE IF EXISTS `detalle_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_ventas` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_venta` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `nombre_empaque_personalizado` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_venta` (`id_venta`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_ventas_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE CASCADE,
  CONSTRAINT `detalle_ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_ventas`
--

LOCK TABLES `detalle_ventas` WRITE;
/*!40000 ALTER TABLE `detalle_ventas` DISABLE KEYS */;
INSERT INTO `detalle_ventas` VALUES (1,1,1,1,27.30,27.30,NULL),(2,2,1,1,49.14,49.14,NULL),(3,3,1,1,27.30,27.30,NULL),(4,4,1,3,27.30,81.90,NULL),(5,5,4,3,15.00,45.00,NULL),(6,6,1,1,27.30,27.30,NULL),(7,6,4,1,15.00,15.00,NULL),(8,7,1,2,27.30,54.60,NULL),(9,8,1,1,92.82,92.82,NULL),(10,8,4,1,51.00,51.00,NULL),(11,9,1,14,27.30,382.20,NULL),(12,10,3,3,19.51,58.54,NULL),(13,11,1,1,27.30,27.30,NULL),(14,12,6,1,150.00,150.00,NULL),(15,13,6,1,150.00,150.00,NULL),(16,14,1,2,13.65,27.30,NULL),(17,15,3,1,32.52,32.52,NULL),(18,16,4,1,15.00,15.00,NULL),(19,17,2,1,150.00,150.00,NULL),(20,18,3,6,32.52,195.12,NULL),(21,19,1,1,27.30,27.30,NULL),(22,20,5,1,32.40,32.40,NULL),(23,21,5,1,32.40,32.40,NULL),(24,22,1,1,49.14,49.14,NULL),(25,23,5,1,32.40,32.40,NULL),(26,24,5,1,32.40,32.40,NULL),(27,25,1,1,49.14,49.14,NULL),(28,26,1,1,49.14,49.14,NULL),(29,27,3,1,58.54,58.54,NULL),(30,28,4,1,27.00,27.00,NULL),(31,29,3,1,110.57,110.57,NULL),(32,30,2,1,85.00,85.00,NULL),(33,30,6,1,45.00,45.00,NULL),(34,31,3,7,32.52,227.64,NULL),(35,32,4,1,15.00,15.00,NULL);
/*!40000 ALTER TABLE `detalle_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `precio` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `id_categoria` int DEFAULT NULL,
  `tostado` varchar(50) DEFAULT NULL,
  `peso` varchar(20) DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `es_visible` tinyint(1) DEFAULT '1',
  `tipo` varchar(50) DEFAULT 'Regular',
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Café tostado','Café de altura tostado artesanal.',27.30,16,1,'Medio','250g','cafe1',1,'Regular'),(2,'Reserva de especialidad','Edición limitada notas florales.',85.00,3,1,'Claro','250g','cafe2',1,'EdicionLimitada'),(3,'Café de taza','Aroma en tu mesa.',32.52,1,1,'Natural','200g','cafe3',1,'Regular'),(4,'Cacao tostado','Cacao artesanal, origen Jaén.',15.00,2,2,'Natural','200g','cacao-barra1',1,'Regular'),(5,'Cacao tostado sin Cascara','Cacao sin procesar, ideal para repostería y bebidas.',18.00,16,2,'Natural','250g','cacao-barra2',1,'Regular'),(6,'Cacao en barra sin azúcar','Cacao blanco de aroma extra fino. Joya de Jaén.',45.00,0,2,'Ligero','150g','cacao-barra3',0,'EdicionLimitada');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservas`
--

DROP TABLE IF EXISTS `reservas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservas` (
  `id_reserva` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_producto` int NOT NULL,
  `estado` varchar(30) DEFAULT NULL,
  `fecha_solicitud` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_reserva`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservas`
--

LOCK TABLES `reservas` WRITE;
/*!40000 ALTER TABLE `reservas` DISABLE KEYS */;
INSERT INTO `reservas` VALUES (1,3,6,'CANCELADO','2026-02-21 02:19:13'),(2,3,2,'CANCELADO','2026-02-21 02:21:31'),(3,3,6,'LISTO_PARA_PAGO','2026-02-21 02:22:22'),(4,3,2,'CANCELADO','2026-02-21 02:29:02'),(5,2,2,'LISTO_PARA_PAGO','2026-02-25 04:18:45'),(6,2,6,'LISTO_PARA_PAGO','2026-02-25 04:20:56'),(7,2,2,'LISTO_PARA_PAGO','2026-02-25 04:26:14'),(8,2,6,'CANCELADO','2026-02-25 04:28:11');
/*!40000 ALTER TABLE `reservas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'cliente',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Anthony','admin@donrosel.com','12345','admin','2026-02-20 23:12:13'),(2,'Juan Perez','correo@ejemplo.com','123456','cliente','2026-02-21 00:14:11'),(3,'Elias','eilias@gmail.com','123456','cliente','2026-02-21 02:16:54');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `id_venta` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `fecha` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `monto_total` decimal(10,2) NOT NULL,
  `metodo_pago` enum('tarjeta','yape','efectivo') NOT NULL,
  `estado` enum('pendiente_pago','pagado','preparando','enviado','entregado','cancelado') DEFAULT 'pendiente_pago',
  `nro_operacion` varchar(50) DEFAULT NULL,
  `nombre_titular` varchar(100) DEFAULT NULL,
  `direccion_envio` text,
  `telefono_contacto` varchar(20) DEFAULT NULL,
  `es_venta_externa` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_venta`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,2,'2026-02-21 00:14:27',27.30,'yape','cancelado',NULL,'Juan Perez','no se','987678876',0),(2,2,'2026-02-21 00:17:01',49.14,'yape','cancelado',NULL,'Juan Perez','no se','987678876',0),(3,NULL,'2026-02-21 00:22:55',27.30,'efectivo','cancelado',NULL,'Anthony Mejia','calle los periodistas','964500271',1),(4,NULL,'2026-02-21 00:30:29',81.90,'efectivo','cancelado',NULL,'Anthony Mejia','calle los periodistas','964500271',1),(5,NULL,'2026-02-21 00:41:05',45.00,'yape','cancelado',NULL,'Anthony Mejia','calle los periodistas','964500271',1),(6,2,'2026-02-21 00:44:28',42.30,'yape','cancelado',NULL,'Juan Perez','no se','987678876',0),(7,NULL,'2026-02-21 00:48:10',54.60,'yape','pagado',NULL,'Anthony Mejia','calle los periodistas','964500271',1),(8,2,'2026-02-21 00:48:42',143.82,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(9,NULL,'2026-02-21 01:33:50',382.20,'efectivo','pagado',NULL,'TOMY Mejia','calle los periodistas','964500271',1),(10,NULL,'2026-02-21 01:37:51',58.54,'yape','pendiente_pago',NULL,'Juan Perez','calle los periodistas','987678876',0),(11,NULL,'2026-02-21 01:38:43',27.30,'efectivo','pagado',NULL,'','Jaen-cajamarca','',1),(12,3,'2026-02-21 02:19:55',150.00,'tarjeta','pendiente_pago',NULL,'Elias','Jaen-cajamarca','987678876',0),(13,3,'2026-02-21 02:23:59',150.00,'yape','pendiente_pago',NULL,'Elias','Jaen-cajamarca','987678876',0),(14,3,'2026-02-21 02:24:44',27.30,'yape','entregado',NULL,'Elias','calle los periodistas','987678876',0),(15,3,'2026-02-21 02:26:24',32.52,'yape','cancelado',NULL,'Elias','no se','987678876',0),(16,3,'2026-02-21 02:27:55',15.00,'yape','cancelado',NULL,'Elias','no se','987678876',0),(17,3,'2026-02-21 02:29:53',150.00,'tarjeta','pendiente_pago',NULL,'Elias','no se','987678876',0),(18,NULL,'2026-02-21 02:32:08',195.12,'yape','pagado',NULL,'TOMY Mejia','calle los periodistas','964500271',1),(19,2,'2026-02-21 02:39:03',27.30,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(20,NULL,'2026-02-24 19:11:57',32.40,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(21,2,'2026-02-24 19:15:12',32.40,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(22,2,'2026-02-24 19:16:53',49.14,'yape','pendiente_pago',NULL,'Juan Perez','no se','964500271',0),(23,NULL,'2026-02-24 19:38:09',32.40,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(24,2,'2026-02-24 19:44:39',32.40,'tarjeta','pendiente_pago',NULL,'Juan Perez','calle los periodistas','987678876',0),(25,NULL,'2026-02-24 20:05:11',49.14,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(26,NULL,'2026-02-24 20:13:41',49.14,'yape','pendiente_pago',NULL,'NETO ','no se','987678876',0),(27,NULL,'2026-02-24 20:18:28',58.54,'tarjeta','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(28,NULL,'2026-02-24 20:27:35',27.00,'tarjeta','pendiente_pago',NULL,'Alvares','no se','987678876',0),(29,NULL,'2026-02-24 20:29:17',110.57,'yape','pendiente_pago',NULL,'tom','noseee','98765789',0),(30,2,'2026-02-25 04:30:26',130.00,'yape','pendiente_pago',NULL,'Juan Perez','no se','987678876',0),(31,NULL,'2026-10-13 20:01:45',227.64,'yape','pendiente_pago',NULL,'anthony ','los laureles ','916975142',0),(32,2,'2026-10-13 20:03:13',15.00,'yape','pendiente_pago',NULL,'Juan Perez','los condominios ','987867890',0);
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'proyectodonrosel'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-14  0:15:35
