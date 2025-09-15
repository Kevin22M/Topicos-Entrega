-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: clinicae
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB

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
-- Table structure for table `agenda`
--

DROP TABLE IF EXISTS `agenda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agenda` (
  `ID_AGENDA` int(11) NOT NULL AUTO_INCREMENT,
  `ID_DOCTOR` int(11) NOT NULL,
  `FECHA_DISPONIBILIDAD` date NOT NULL,
  `HORA_DISPONIBILIDAD` time NOT NULL,
  PRIMARY KEY (`ID_AGENDA`),
  KEY `ID_DOCTOR` (`ID_DOCTOR`),
  CONSTRAINT `agenda_ibfk_1` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `doctor` (`ID_DOCTOR`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agenda`
--

LOCK TABLES `agenda` WRITE;
/*!40000 ALTER TABLE `agenda` DISABLE KEYS */;
INSERT INTO `agenda` VALUES (1,1,'2025-09-05','09:00:00'),(2,1,'2025-09-05','11:00:00'),(3,2,'2025-09-06','10:00:00'),(4,3,'2025-09-06','15:00:00'),(5,4,'2025-09-07','08:30:00'),(6,5,'2025-09-07','13:00:00'),(7,6,'2025-09-09','09:00:00'),(8,6,'2025-09-09','11:00:00'),(9,7,'2025-09-09','14:00:00'),(10,8,'2025-09-10','10:00:00'),(11,9,'2025-09-10','15:00:00'),(12,10,'2025-09-11','08:00:00'),(13,11,'2025-09-11','13:00:00'),(14,12,'2025-09-12','09:30:00'),(15,13,'2025-09-12','11:30:00'),(16,14,'2025-09-13','16:00:00'),(17,11,'2025-09-09','09:00:00'),(18,8,'2025-09-09','11:00:00'),(19,6,'2025-09-09','14:00:00'),(20,2,'2025-09-10','10:00:00'),(21,13,'2025-09-10','15:00:00'),(22,12,'2025-09-11','08:00:00'),(23,14,'2025-09-11','13:00:00'),(24,5,'2025-09-12','09:30:00'),(25,4,'2025-09-12','11:30:00'),(26,10,'2025-09-13','16:00:00');
/*!40000 ALTER TABLE `agenda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agenda_facturador`
--

DROP TABLE IF EXISTS `agenda_facturador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agenda_facturador` (
  `ID_AGENDA_FACTURADOR` int(11) NOT NULL AUTO_INCREMENT,
  `ID_AGENDA` int(11) NOT NULL,
  `ID_FACTURADOR` int(11) NOT NULL,
  PRIMARY KEY (`ID_AGENDA_FACTURADOR`),
  KEY `ID_AGENDA` (`ID_AGENDA`),
  KEY `ID_FACTURADOR` (`ID_FACTURADOR`),
  CONSTRAINT `agenda_facturador_ibfk_1` FOREIGN KEY (`ID_AGENDA`) REFERENCES `agenda` (`ID_AGENDA`),
  CONSTRAINT `agenda_facturador_ibfk_2` FOREIGN KEY (`ID_FACTURADOR`) REFERENCES `facturador` (`ID_FACTURADOR`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agenda_facturador`
--

LOCK TABLES `agenda_facturador` WRITE;
/*!40000 ALTER TABLE `agenda_facturador` DISABLE KEYS */;
INSERT INTO `agenda_facturador` VALUES (1,1,1),(2,2,1),(3,3,2),(4,4,2),(5,5,3),(6,6,3),(7,7,4),(8,8,4),(9,9,5),(10,10,5),(11,11,6),(12,12,7),(13,13,8),(14,14,9),(15,15,10),(16,16,4);
/*!40000 ALTER TABLE `agenda_facturador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_paciente`
--

DROP TABLE IF EXISTS `auditoria_paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_paciente` (
  `ID_AUDITORIA` int(11) NOT NULL AUTO_INCREMENT,
  `ID_PACIENTE` int(11) DEFAULT NULL,
  `ACCION` varchar(50) DEFAULT NULL,
  `FECHA` datetime DEFAULT NULL,
  `USUARIO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_AUDITORIA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_paciente`
--

LOCK TABLES `auditoria_paciente` WRITE;
/*!40000 ALTER TABLE `auditoria_paciente` DISABLE KEYS */;
/*!40000 ALTER TABLE `auditoria_paciente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cita`
--

DROP TABLE IF EXISTS `cita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita` (
  `ID_CITA` int(11) NOT NULL AUTO_INCREMENT,
  `ID_PACIENTE` int(11) NOT NULL,
  `ID_DOCTOR` int(11) NOT NULL,
  `FECHA` date NOT NULL,
  `HORA` time NOT NULL,
  `TIPO` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`ID_CITA`),
  KEY `ID_PACIENTE` (`ID_PACIENTE`),
  KEY `ID_DOCTOR` (`ID_DOCTOR`),
  CONSTRAINT `cita_ibfk_1` FOREIGN KEY (`ID_PACIENTE`) REFERENCES `paciente` (`ID_PACIENTE`),
  CONSTRAINT `cita_ibfk_2` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `doctor` (`ID_DOCTOR`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita`
--

LOCK TABLES `cita` WRITE;
/*!40000 ALTER TABLE `cita` DISABLE KEYS */;
INSERT INTO `cita` VALUES (1,1,1,'2025-09-05','09:00:00','General'),(2,2,2,'2025-09-06','15:00:00','Especialista'),(3,3,3,'2025-09-06','10:00:00','Pediatría'),(4,4,4,'2025-09-07','08:30:00','Odontología'),(5,1,5,'2025-09-07','13:00:00','Dermatología'),(6,5,6,'2025-09-09','09:00:00','Neurología'),(7,6,7,'2025-09-09','14:00:00','Ginecología'),(8,7,8,'2025-09-10','10:00:00','Oftalmología'),(9,8,9,'2025-09-10','15:00:00','Traumatología'),(10,9,10,'2025-09-11','08:00:00','Psiquiatría'),(11,10,11,'2025-09-11','13:00:00','Endocrinología'),(12,11,12,'2025-09-12','09:30:00','Urología'),(13,12,13,'2025-09-12','11:30:00','Reumatología'),(14,13,14,'2025-09-13','16:00:00','Oncología'),(15,12,7,'2025-09-12','11:30:00','Ginecología'),(16,6,12,'2025-09-09','14:00:00','Ginecología'),(17,3,2,'2025-09-13','17:00:00','Pediatría');
/*!40000 ALTER TABLE `cita` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER tri_EvitarCitaDuplicada
BEFORE INSERT ON CITA
FOR EACH ROW
BEGIN
    DECLARE v_count INT;

    SELECT COUNT(*) INTO v_count
    FROM CITA
    WHERE ID_DOCTOR = NEW.ID_DOCTOR
      AND FECHA = NEW.FECHA
      AND HORA = NEW.HORA;

    IF v_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El doctor ya tiene una cita en esa fecha y hora';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `cita_facturador`
--

DROP TABLE IF EXISTS `cita_facturador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita_facturador` (
  `ID_CITA_FACTURADOR` int(11) NOT NULL AUTO_INCREMENT,
  `ID_CITA` int(11) NOT NULL,
  `ID_FACTURADOR` int(11) NOT NULL,
  PRIMARY KEY (`ID_CITA_FACTURADOR`),
  KEY `ID_CITA` (`ID_CITA`),
  KEY `ID_FACTURADOR` (`ID_FACTURADOR`),
  CONSTRAINT `cita_facturador_ibfk_1` FOREIGN KEY (`ID_CITA`) REFERENCES `cita` (`ID_CITA`),
  CONSTRAINT `cita_facturador_ibfk_2` FOREIGN KEY (`ID_FACTURADOR`) REFERENCES `facturador` (`ID_FACTURADOR`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita_facturador`
--

LOCK TABLES `cita_facturador` WRITE;
/*!40000 ALTER TABLE `cita_facturador` DISABLE KEYS */;
INSERT INTO `cita_facturador` VALUES (1,1,1),(2,2,1),(3,3,2),(4,4,3),(5,5,2),(6,6,4),(7,7,5),(8,8,6),(9,9,7),(10,10,8),(11,11,9),(12,12,10),(13,13,4),(14,14,5),(15,15,6);
/*!40000 ALTER TABLE `cita_facturador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultorio`
--

DROP TABLE IF EXISTS `consultorio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consultorio` (
  `ID_CONSULTORIO` int(11) NOT NULL AUTO_INCREMENT,
  `NUMERO` int(11) NOT NULL,
  `TIPO` varchar(40) DEFAULT NULL,
  `PISO` varchar(10) NOT NULL,
  `RECURSOS` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ID_CONSULTORIO`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultorio`
--

LOCK TABLES `consultorio` WRITE;
/*!40000 ALTER TABLE `consultorio` DISABLE KEYS */;
INSERT INTO `consultorio` VALUES (1,101,'General','1','Camilla, escritorio, computador'),(2,102,'Pediatría','1','Camilla pediátrica, juguetes, balanza'),(3,201,'Cardiología','2','ECG, tensiómetro, camilla especial'),(4,202,'Odontología','2','Sillón dental, equipo de rayos X'),(5,301,'Dermatología','3','Lámpara, dermatoscopio, camilla'),(6,302,'Neurología','3','Electroencefalógrafo, camilla, computadora'),(7,303,'Ginecología','3','Ecógrafo, camilla ginecológica, instrumental'),(8,304,'Oftalmología','3','Lámpara de hendidura, optotipo, tonómetro'),(9,305,'Traumatología','3','Rayos X portátil, férulas, camilla ortopédica'),(10,401,'Psiquiatría','4','Sillones, escritorio, equipo psicométrico'),(11,402,'Endocrinología','4','Ecógrafo tiroideo, tensiómetro, computador'),(12,403,'Urología','4','Ecógrafo, cistoscopio, camilla'),(13,404,'Reumatología','4','Ecógrafo, camilla, tensiómetro'),(14,405,'Oncología','4','Equipo de quimioterapia, monitor'),(15,406,'Geriatría','4','Camilla geriátrica, tensiómetro, bastones');
/*!40000 ALTER TABLE `consultorio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `ID_DOCTOR` int(11) NOT NULL AUTO_INCREMENT,
  `ID_CONSULTORIO` int(11) NOT NULL,
  `NOMBRE` varchar(40) NOT NULL,
  `PRIMER_APELLIDO` varchar(40) NOT NULL,
  `SEGUNDO_APELLIDO` varchar(40) DEFAULT NULL,
  `CEDULA` varchar(10) NOT NULL,
  `TELEFONO` varchar(20) DEFAULT NULL,
  `CORREO_ELECTRONICO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_DOCTOR`),
  KEY `ID_CONSULTORIO` (`ID_CONSULTORIO`),
  CONSTRAINT `doctor_ibfk_1` FOREIGN KEY (`ID_CONSULTORIO`) REFERENCES `consultorio` (`ID_CONSULTORIO`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (1,1,'Juan','Pérez','Rodríguez','1023403023','3115556677','juan.perez@clinic.com'),(2,3,'María','Gómez','Luna','1024504423','3126667788','maria.gomez@clinic.com'),(3,1,'Luis','Torres',NULL,'1023480983','3137778899','luis.torres@clinic.com'),(4,4,'Carolina','Mendoza','Ríos','1023484001','3148889900','carolina.mendoza@clinic.com'),(5,5,'Felipe','Ramírez',NULL,'1023499412','3159990011','felipe.ramirez@clinic.com'),(6,6,'Andrés','Muñoz','Díaz','1023844130','3101112233','andres.munoz@clinic.com'),(7,7,'Claudia','Suárez','Pardo','1023481910','3102223344','claudia.suarez@clinic.com'),(8,8,'Ricardo','Vega','López','1001484403','3103334455','ricardo.vega@clinic.com'),(9,9,'Natalia','Torres','Sánchez','1023484499','3104445566','natalia.torres@clinic.com'),(10,10,'Diego','Pineda','Ortega','1023444893','3105556677','diego.pineda@clinic.com'),(11,11,'Patricia','Cárdenas','Morales','1023484423','3106667788','patricia.cardenas@clinic.com'),(12,12,'Fernando','Jiménez','Castro','1010484419','3107778899','fernando.jimenez@clinic.com'),(13,13,'Liliana','Reyes','Quintero','1020348440','3108889900','liliana.reyes@clinic.com'),(14,14,'Oscar','Salazar','Mendoza','1023210001','3109990011','oscar.salazar@clinic.com'),(15,15,'Mónica','García','Navarro','1022138440','3111112233','monica.garcia@clinic.com');
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_especialidad`
--

DROP TABLE IF EXISTS `doctor_especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_especialidad` (
  `ID_DOCTOR_ESPECIALIDAD` int(11) NOT NULL AUTO_INCREMENT,
  `ID_DOCTOR` int(11) NOT NULL,
  `ID_ESPECIALIDAD` int(11) NOT NULL,
  PRIMARY KEY (`ID_DOCTOR_ESPECIALIDAD`),
  KEY `ID_DOCTOR` (`ID_DOCTOR`),
  KEY `ID_ESPECIALIDAD` (`ID_ESPECIALIDAD`),
  CONSTRAINT `doctor_especialidad_ibfk_1` FOREIGN KEY (`ID_DOCTOR`) REFERENCES `doctor` (`ID_DOCTOR`),
  CONSTRAINT `doctor_especialidad_ibfk_2` FOREIGN KEY (`ID_ESPECIALIDAD`) REFERENCES `especialidad` (`ID_ESPECIALIDAD`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_especialidad`
--

LOCK TABLES `doctor_especialidad` WRITE;
/*!40000 ALTER TABLE `doctor_especialidad` DISABLE KEYS */;
INSERT INTO `doctor_especialidad` VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),(6,1,3),(7,6,6),(8,7,7),(9,8,8),(10,9,9),(11,10,10),(12,11,11),(13,12,12),(14,13,13),(15,14,14),(16,15,15),(17,6,9),(18,12,7);
/*!40000 ALTER TABLE `doctor_especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `especialidad`
--

DROP TABLE IF EXISTS `especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `especialidad` (
  `ID_ESPECIALIDAD` int(11) NOT NULL AUTO_INCREMENT,
  `NUMERO_LICENCIA` varchar(20) NOT NULL,
  `TIPO` varchar(40) DEFAULT NULL,
  `COMPLEJIDAD` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`ID_ESPECIALIDAD`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especialidad`
--

LOCK TABLES `especialidad` WRITE;
/*!40000 ALTER TABLE `especialidad` DISABLE KEYS */;
INSERT INTO `especialidad` VALUES (1,'LIC-001','Medicina General','Baja'),(2,'LIC-002','Pediatría','Media'),(3,'LIC-003','Cardiología','Alta'),(4,'LIC-004','Odontología','Media'),(5,'LIC-005','Dermatología','Media'),(6,'LIC-006','Neurología','Alta'),(7,'LIC-007','Ginecología','Media'),(8,'LIC-008','Oftalmología','Media'),(9,'LIC-009','Traumatología','Alta'),(10,'LIC-010','Psiquiatría','Media'),(11,'LIC-011','Endocrinología','Alta'),(12,'LIC-012','Urología','Alta'),(13,'LIC-013','Reumatología','Alta'),(14,'LIC-014','Oncología','Alta'),(15,'LIC-015','Geriatría','Media');
/*!40000 ALTER TABLE `especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facturador`
--

DROP TABLE IF EXISTS `facturador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facturador` (
  `ID_FACTURADOR` int(11) NOT NULL AUTO_INCREMENT,
  `NOMBRE` varchar(40) NOT NULL,
  `PRIMER_APELLIDO` varchar(40) NOT NULL,
  `SEGUNDO_APELLIDO` varchar(40) DEFAULT NULL,
  `CORREO_ELECTRONICO` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_FACTURADOR`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facturador`
--

LOCK TABLES `facturador` WRITE;
/*!40000 ALTER TABLE `facturador` DISABLE KEYS */;
INSERT INTO `facturador` VALUES (1,'Laura','Gómez','Pérez','laura.gomez@clinic.com'),(2,'Carlos','Martínez',NULL,'carlos.martinez@clinic.com'),(3,'Ana','Torres','López','ana.torres@clinic.com'),(4,'Javier','Morales','Santos','javier.morales@clinic.com'),(5,'Marta','Vargas','Quintero','marta.vargas@clinic.com'),(6,'Lucía','Fernández',NULL,'lucia.fernandez@clinic.com'),(7,'Ricardo','Salazar','Pérez','ricardo.salazar@clinic.com'),(8,'Elena','Navarro',NULL,'elena.navarro@clinic.com'),(9,'Héctor','Ríos','García','hector.rios@clinic.com'),(10,'Verónica','Castro','López','veronica.castro@clinic.com'),(11,'Daniela','Cruz','Jiménez','daniela.cruz@clinic.com'),(12,'Esteban','Silva',NULL,'esteban.silva@clinic.com'),(13,'Paola','Gutiérrez','Mendoza','paola.gutierrez@clinic.com');
/*!40000 ALTER TABLE `facturador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historia_clinica`
--

DROP TABLE IF EXISTS `historia_clinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historia_clinica` (
  `ID_HISTORIA` int(11) NOT NULL AUTO_INCREMENT,
  `ID_PACIENTE` int(11) NOT NULL,
  `NUMERO_CONSULTA` int(11) NOT NULL,
  `CONSULTA_POR` varchar(400) NOT NULL,
  `MOTIVO` varchar(400) DEFAULT NULL,
  `FECHA` date NOT NULL,
  `HORA` time NOT NULL,
  `DIAGNOSTICO` varchar(400) DEFAULT NULL,
  `MEDICACION` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ID_HISTORIA`),
  KEY `ID_PACIENTE` (`ID_PACIENTE`),
  CONSTRAINT `historia_clinica_ibfk_1` FOREIGN KEY (`ID_PACIENTE`) REFERENCES `paciente` (`ID_PACIENTE`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historia_clinica`
--

LOCK TABLES `historia_clinica` WRITE;
/*!40000 ALTER TABLE `historia_clinica` DISABLE KEYS */;
INSERT INTO `historia_clinica` VALUES (1,1,1,'Chequeo general','Dolor de cabeza','2025-08-01','09:00:00','Migraña leve','Ibuprofeno'),(2,1,2,'Revisión','Control anual','2025-08-20','11:00:00','Buen estado',NULL),(3,2,1,'Cardiología','Dolor en el pecho','2025-08-05','10:30:00','Angina leve','Aspirina'),(4,3,1,'Pediatría','Dolor abdominal','2025-08-10','14:00:00','Gastroenteritis','Suero oral'),(5,4,1,'Odontología','Dolor muela','2025-08-12','16:00:00','Caries avanzada','Amoxicilina'),(6,3,2,'Pediatría','Control crecimiento','2025-09-01','09:30:00','Desarrollo normal',NULL),(7,6,1,'Neurología','Convulsiones','2025-09-02','10:00:00','Epilepsia controlada','Carbamazepina'),(8,7,1,'Ginecología','Dolor abdominal','2025-09-03','11:00:00','Quiste ovárico','Antiinflamatorios'),(9,8,1,'Oftalmología','Dificultad visual','2025-09-04','14:30:00','Miopía','Lentes correctivos'),(10,9,1,'Traumatología','Dolor rodilla','2025-09-05','15:00:00','Lesión meniscal','Reposo, fisioterapia'),(11,10,1,'Psiquiatría','Ansiedad','2025-09-06','16:00:00','Trastorno de ansiedad leve','Sertralina'),(12,11,1,'Endocrinología','Fatiga','2025-09-07','09:00:00','Hipotiroidismo','Levotiroxina'),(13,12,1,'Urología','Dolor al orinar','2025-09-07','10:30:00','Infección urinaria','Ciprofloxacino'),(14,13,1,'Reumatología','Dolor articular','2025-09-08','11:00:00','Artritis reumatoide','Metotrexato'),(15,14,1,'Oncología','Revisión cáncer de mama','2025-09-08','12:00:00','Lesión sospechosa','Quimioterapia inicial');
/*!40000 ALTER TABLE `historia_clinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `ID_PACIENTE` int(11) NOT NULL AUTO_INCREMENT,
  `NOMBRE` varchar(80) NOT NULL,
  `PRIMER_APELLIDO` varchar(40) NOT NULL,
  `SEGUNDO_APELLIDO` varchar(40) DEFAULT NULL,
  `CEDULA` varchar(10) NOT NULL,
  `FECHA_NACIMIENTO` date NOT NULL,
  `GENERO` varchar(20) NOT NULL,
  `CORREO_ELECTRONICO` varchar(100) NOT NULL,
  `DIRECCION` varchar(100) DEFAULT NULL,
  `TELEFONO` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID_PACIENTE`),
  UNIQUE KEY `CORREO_ELECTRONICO` (`CORREO_ELECTRONICO`),
  UNIQUE KEY `idx_cedula` (`CEDULA`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES (1,'Sofía','Ramírez','García','1023434223','1990-05-12','Femenino','sofia.ramirez@mail.com','Calle 123','3001112233'),(2,'Andrés','López','Martínez','1023484423','1985-07-22','Masculino','andres.lopez@mail.com','Carrera 45','3002223344'),(3,'Valentina','Moreno',NULL,'1098484423','2000-03-15','Femenino','valentina.moreno@mail.com','Avenida 7','3103334455'),(4,'Camilo','Torres','Hernández','1003484423','1975-12-30','Masculino','camilo.torres@mail.com','Calle 89','3204445566'),(5,'Mateo','Fernández','Ruiz','1023484373','2018-04-10','Masculino','mateo.fernandez@mail.com','Calle 45','3005556677'),(6,'Isabella','Gómez','Soto','1021284423','2015-11-20','Femenino','isabella.gomez@mail.com','Carrera 32','3016667788'),(7,'Samuel','Martínez','Pérez','1023323423','1978-06-05','Masculino','samuel.martinez@mail.com','Av. 20','3027778899'),(8,'Valeria','Luna','Mendoza','1000484423','1995-01-18','Femenino','valeria.luna@mail.com','Calle 11','3038889900'),(9,'Emiliano','Ríos',NULL,'1023480213','2003-09-22','Masculino','emiliano.rios@mail.com','Cra 8','3049990011'),(10,'Gabriela','Castro','Ortega','1020214203','1965-02-14','Femenino','gabriela.castro@mail.com','Calle 56','3051112233'),(11,'Julián','Navarro','Ramírez','1023123423','1955-08-25','Masculino','julian.navarro@mail.com','Cra 12','3062223344'),(12,'Mariana','Silva','Cárdenas','1001034823','1988-07-30','Femenino','mariana.silva@mail.com','Calle 90','3073334455'),(13,'Sebastián','Quintero','Lozano','1023484412','2010-10-05','Masculino','sebastian.quintero@mail.com','Av. Central','3084445566'),(14,'Camila','Moreno','Patiño','1023484400','1970-03-12','Femenino','camila.moreno@mail.com','Calle 77','3095556677');
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER tri_AuditoriaPaciente
AFTER INSERT ON PACIENTE
FOR EACH ROW
BEGIN
    INSERT INTO AUDITORIA_PACIENTE (ID_PACIENTE, ACCION, FECHA, USUARIO)
    VALUES (NEW.ID_PACIENTE, 'INSERTAR PACIENTE', NOW(), USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping routines for database 'clinicae'
--
/*!50003 DROP PROCEDURE IF EXISTS `ActualizarTelefonoPaciente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `ActualizarTelefonoPaciente`(
    IN p_id_paciente INT,
    INOUT p_telefono VARCHAR(20)
)
BEGIN
    DECLARE v_actual VARCHAR(20);

    SELECT TELEFONO INTO v_actual
    FROM PACIENTE
    WHERE ID_PACIENTE = p_id_paciente;

    UPDATE PACIENTE
    SET TELEFONO = p_telefono
    WHERE ID_PACIENTE = p_id_paciente;

    SET p_telefono = v_actual;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `AgregarCita` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `AgregarCita`(
	IN p_id_paciente INT, 
	IN p_id_doctor INT, 
	IN p_fecha DATE, 
	IN p_hora TIME, 
	IN p_tipo VARCHAR (40)
	)
BEGIN 
	INSERT INTO cita (id_paciente, id_doctor, fecha, hora, tipo)
	VALUES (p_id_paciente, p_id_doctor, p_fecha, p_hora, p_tipo);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Cancelar_EliminarCita` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `Cancelar_EliminarCita`(
    IN p_id_cita INT,
    OUT p_mensaje VARCHAR(200)
)
BEGIN
    DECLARE exit HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error: No se pudo cancelar la cita';
    END;

    START TRANSACTION;

    DELETE FROM CITA_FACTURADOR
    WHERE ID_CITA = p_id_cita;
    
    DELETE FROM CITA
    WHERE ID_CITA = p_id_cita;

    COMMIT;
    SET p_mensaje = CONCAT('Cita con ID ', p_id_cita, ' cancelada correctamente');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-14 17:08:19
