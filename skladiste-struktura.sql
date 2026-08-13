-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: skladiste-struktura
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `dim_artikal`
--

DROP TABLE IF EXISTS `dim_artikal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_artikal` (
  `IdArt` int(20) NOT NULL,
  `Naziv` varchar(100) NOT NULL,
  `IdKat` int(20) NOT NULL,
  PRIMARY KEY (`IdArt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_kategorija`
--

DROP TABLE IF EXISTS `dim_kategorija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_kategorija` (
  `IdKat` int(20) NOT NULL,
  `Naziv` varchar(50) NOT NULL,
  PRIMARY KEY (`IdKat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_korisnik`
--

DROP TABLE IF EXISTS `dim_korisnik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_korisnik` (
  `IdKor` int(20) NOT NULL,
  `Pol` enum('M','Z') NOT NULL,
  `Uzrast` int(20) NOT NULL,
  `IdMes` int(20) NOT NULL,
  PRIMARY KEY (`IdKor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_mesto`
--

DROP TABLE IF EXISTS `dim_mesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_mesto` (
  `IdMes` int(20) NOT NULL,
  `Mesto` varchar(50) NOT NULL,
  PRIMARY KEY (`IdMes`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_vreme`
--

DROP TABLE IF EXISTS `dim_vreme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_vreme` (
  `IdVre` int(20) NOT NULL AUTO_INCREMENT,
  `Datum` date NOT NULL,
  `Vreme` time NOT NULL,
  `Godina` int(20) NOT NULL,
  `Mesec` int(20) NOT NULL,
  `Dan` int(20) NOT NULL,
  `Sat` int(20) NOT NULL,
  `Minut` int(20) NOT NULL,
  PRIMARY KEY (`IdVre`),
  UNIQUE KEY `uq_datum_vreme` (`Datum`,`Vreme`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fakt_prodaja`
--

DROP TABLE IF EXISTS `fakt_prodaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fakt_prodaja` (
  `IdKat` int(20) NOT NULL,
  `IdVre` int(20) NOT NULL,
  `IdKup` int(20) NOT NULL,
  `IdPro` int(20) NOT NULL,
  `BrojProdatih` int(20) NOT NULL,
  `IznosProdatih` decimal(10,2) NOT NULL,
  PRIMARY KEY (`IdKat`,`IdVre`,`IdKup`,`IdPro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fakt_recenzija`
--

DROP TABLE IF EXISTS `fakt_recenzija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fakt_recenzija` (
  `IdVre` int(20) NOT NULL,
  `IdArt` int(20) NOT NULL,
  `IdKup` int(20) NOT NULL,
  `IdPro` int(20) NOT NULL,
  `BrojRecenzija` int(20) NOT NULL,
  `Ocena` int(11) NOT NULL,
  PRIMARY KEY (`IdVre`,`IdArt`,`IdKup`,`IdPro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `poslednja_izmena`
--

DROP TABLE IF EXISTS `poslednja_izmena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `poslednja_izmena` (
  `id` int(20) NOT NULL,
  `datum_poslednje_izmene` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
INSERT INTO poslednja_izmena (id, datum_poslednje_izmene)
VALUES (1, '1900-01-01 00:00:00')
ON DUPLICATE KEY UPDATE datum_poslednje_izmene = VALUES(datum_poslednje_izmene);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-08 12:28:29
