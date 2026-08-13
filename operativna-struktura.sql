-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: operativna-struktura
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
-- Table structure for table `artikal`
--

DROP TABLE IF EXISTS `artikal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artikal` (
  `IdArt` int(11) NOT NULL,
  `Naziv` varchar(255) NOT NULL,
  `Opis` text DEFAULT NULL,
  `Cena` decimal(10,2) NOT NULL,
  `Popust` decimal(10,2) DEFAULT 0.00,
  `Kolicina` int(11) NOT NULL,
  `IdKor` int(11) NOT NULL,
  `IdKat` int(11) NOT NULL,
  `DatKre` datetime NOT NULL DEFAULT current_timestamp(),
  `DatIzm` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`IdArt`),
  KEY `IdKor` (`IdKor`),
  KEY `IdKat` (`IdKat`),
  CONSTRAINT `artikal_ibfk_1` FOREIGN KEY (`IdKor`) REFERENCES `korisnik` (`IdKor`),
  CONSTRAINT `artikal_ibfk_2` FOREIGN KEY (`IdKat`) REFERENCES `kategorija` (`IdKat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kategorija`
--

DROP TABLE IF EXISTS `kategorija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategorija` (
  `IdKat` int(11) NOT NULL,
  `Naziv` varchar(255) NOT NULL,
  `DatKre` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`IdKat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `korisnik`
--

DROP TABLE IF EXISTS `korisnik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik` (
  `IdKor` int(11) NOT NULL,
  `Ime` varchar(255) NOT NULL,
  `Prezime` varchar(255) NOT NULL,
  `Mobilni` varchar(20) DEFAULT NULL,
  `Email` varchar(255) NOT NULL,
  `Godiste` int(11) NOT NULL,
  `Pol` varchar(10) NOT NULL,
  `IdM` int(11) NOT NULL,
  `DatKre` datetime NOT NULL DEFAULT current_timestamp(),
  `DatIzm` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`IdKor`),
  UNIQUE KEY `Email` (`Email`),
  KEY `IdM` (`IdM`),
  CONSTRAINT `korisnik_ibfk_1` FOREIGN KEY (`IdM`) REFERENCES `mesto` (`IdMes`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `korpa`
--

DROP TABLE IF EXISTS `korpa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `korpa` (
  `IdKor` int(11) NOT NULL,
  `IdArt` int(11) NOT NULL,
  `Kolicina` int(11) NOT NULL,
  PRIMARY KEY (`IdKor`,`IdArt`),
  KEY `IdArt` (`IdArt`),
  CONSTRAINT `korpa_ibfk_1` FOREIGN KEY (`IdKor`) REFERENCES `korisnik` (`IdKor`),
  CONSTRAINT `korpa_ibfk_2` FOREIGN KEY (`IdArt`) REFERENCES `artikal` (`IdArt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mesto`
--

DROP TABLE IF EXISTS `mesto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mesto` (
  `IdMes` int(11) NOT NULL,
  `Mesto` varchar(255) NOT NULL,
  `DatKre` datetime NOT NULL DEFAULT current_timestamp(),
  `DatIzm` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`IdMes`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `narudzbina`
--

DROP TABLE IF EXISTS `narudzbina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `narudzbina` (
  `IdNar` int(11) NOT NULL,
  `IdKor` int(11) NOT NULL,
  `Datum` date NOT NULL,
  `Vreme` time NOT NULL,
  `Iznos` decimal(10,2) NOT NULL,
  PRIMARY KEY (`IdNar`),
  KEY `IdKor` (`IdKor`),
  CONSTRAINT `narudzbina_ibfk_1` FOREIGN KEY (`IdKor`) REFERENCES `korisnik` (`IdKor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recenzija`
--

DROP TABLE IF EXISTS `recenzija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recenzija` (
  `IdKor` int(11) NOT NULL,
  `IdArt` int(11) NOT NULL,
  `Ocena` int(11) NOT NULL,
  `Opis` text DEFAULT NULL,
  `Datum` date NOT NULL,
  `Vreme` time NOT NULL,
  PRIMARY KEY (`IdKor`,`IdArt`,`Datum`,`Vreme`),
  KEY `IdArt` (`IdArt`),
  CONSTRAINT `recenzija_ibfk_1` FOREIGN KEY (`IdKor`) REFERENCES `korisnik` (`IdKor`),
  CONSTRAINT `recenzija_ibfk_2` FOREIGN KEY (`IdArt`) REFERENCES `artikal` (`IdArt`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`Ocena` between 1 and 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stavka`
--

DROP TABLE IF EXISTS `stavka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stavka` (
  `IdNar` int(11) NOT NULL,
  `IdArt` int(11) NOT NULL,
  `Iznos` decimal(10,2) NOT NULL,
  `Kolicina` int(11) NOT NULL,
  PRIMARY KEY (`IdNar`,`IdArt`),
  KEY `IdArt` (`IdArt`),
  CONSTRAINT `stavka_ibfk_1` FOREIGN KEY (`IdNar`) REFERENCES `narudzbina` (`IdNar`),
  CONSTRAINT `stavka_ibfk_2` FOREIGN KEY (`IdArt`) REFERENCES `artikal` (`IdArt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-08 12:30:04
