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
-- Dumping data for table `artikal`
--

LOCK TABLES `artikal` WRITE;
/*!40000 ALTER TABLE `artikal` DISABLE KEYS */;
INSERT INTO `artikal` VALUES (1,'Čokolada','Milka lesnik',200.00,0.00,100,1,1,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(2,'Jakna','Zimska jakna',7500.00,10.00,20,2,2,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(3,'Patike','Sportske patike za trčanje',9500.00,5.00,15,3,3,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(4,'Roman','Ljubavni roman',1200.00,0.00,40,4,4,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(5,'Tegovi','Set tegova 20kg',6000.00,0.00,10,5,5,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(6,'Sto','Drveni trpezarijski sto',18000.00,7.00,5,6,6,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(7,'Lutka','Barbie lutka',2200.00,0.00,25,7,7,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(8,'Laptop','Lenovo',55000.00,8.00,12,8,8,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(9,'Šampon','Prirodni šampon',650.00,0.00,60,9,9,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(10,'Slika','Unikatna slika autora.',30200.00,5.00,18,10,10,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(11,'Punjač','USB punjač za auto',1200.00,10.00,30,11,11,'2026-02-06 16:35:57','2026-02-06 16:35:57'),(12,'Mikser','Ručni kuhinjski mikser',4500.00,5.00,18,12,12,'2026-02-06 16:35:57','2026-02-06 16:35:57'),(13,'Tegovi 5kg','Par tegova od 5kg',3000.00,0.00,12,13,13,'2026-02-06 17:38:57','2026-02-06 17:38:57'),(14,'Univerzalni čistač','Sredstvo za čišćenje (1L)',450.00,10.00,60,14,14,'2026-02-06 17:38:57','2026-02-06 17:38:57');
/*!40000 ALTER TABLE `artikal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `kategorija`
--

LOCK TABLES `kategorija` WRITE;
/*!40000 ALTER TABLE `kategorija` DISABLE KEYS */;
INSERT INTO `kategorija` VALUES (1,'Hrana','2026-02-06 10:12:44'),(2,'Odeća','2026-02-06 10:12:44'),(3,'Obuća','2026-02-06 10:12:44'),(4,'Knjige','2026-02-06 10:12:44'),(5,'Sport','2026-02-06 10:12:44'),(6,'Nameštaj','2026-02-06 10:12:44'),(7,'Igračke','2026-02-06 10:12:44'),(8,'Tehnika','2026-02-06 10:12:44'),(9,'Kozmetika','2026-02-06 10:12:44'),(10,'Umetnost','2026-02-06 10:12:44'),(11,'Auto oprema','2026-02-06 16:35:40'),(12,'Kućni aparati','2026-02-06 16:35:40'),(13,'Sport','2026-02-06 17:38:57'),(14,'Kućna hemija','2026-02-06 17:38:57');
/*!40000 ALTER TABLE `kategorija` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `korisnik`
--

LOCK TABLES `korisnik` WRITE;
/*!40000 ALTER TABLE `korisnik` DISABLE KEYS */;
INSERT INTO `korisnik` VALUES (1,'Nera','Mihajlovic','060111111','nera@gmail.com',2003,'Ž',1,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(2,'Savo','Ivanovic','060222222','savo@gmail.com',2005,'M',2,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(3,'Darija','Mihajlovic','060333333','darija@gmail.com',2010,'Ž',3,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(4,'Ilija','Nikolić','060444444','ilija@gmail.com',1997,'M',4,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(5,'Anastasija','Novakovic','060555555','anjica@gmail.com',2003,'Ž',5,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(6,'Luka','Stojanovicc','060666666','luka@gmail.com',2002,'M',6,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(7,'Minja','Krstic','060777777','minja@gmail.com',1995,'Ž',7,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(8,'Nemanja','Stosic','060888888','nemanja@gmail.com',1996,'M',8,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(9,'Sanja','Stanković','060999999','sanja@gmail.com',1977,'Ž',9,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(10,'Predrag','Perkovic','060101010','pedja@gmail.com',1973,'M',10,'2026-02-06 10:12:44','2026-02-06 10:12:44'),(11,'Sofija','Savić','061112211','teodora@gmail.com',2003,'Ž',11,'2026-02-06 16:26:44','2026-02-06 16:26:44'),(12,'Marko','Marović','061229922','marko@gmail.com',1985,'M',12,'2026-02-06 16:26:44','2026-02-06 16:26:44'),(13,'Milica','Jovanović','062130013','milica13@gmail.com',2001,'Ž',13,'2026-02-06 17:38:57','2026-02-06 17:38:57'),(14,'Nikola','Petrović','062140014','nikola14@gmail.com',1992,'M',14,'2026-02-06 17:38:57','2026-02-06 17:38:57');
/*!40000 ALTER TABLE `korisnik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `korpa`
--

LOCK TABLES `korpa` WRITE;
/*!40000 ALTER TABLE `korpa` DISABLE KEYS */;
INSERT INTO `korpa` VALUES (1,2,1),(2,3,1),(3,4,2),(4,5,1),(5,6,1),(6,7,3),(7,8,1),(8,9,2),(9,10,1),(10,1,4),(13,14,2),(14,13,1);
/*!40000 ALTER TABLE `korpa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `mesto`
--

LOCK TABLES `mesto` WRITE;
/*!40000 ALTER TABLE `mesto` DISABLE KEYS */;
INSERT INTO `mesto` VALUES (1,'Jagodina','2026-02-06 10:12:44','2026-02-06 10:12:44'),(2,'Beograd','2026-02-06 10:12:44','2026-02-06 10:12:44'),(3,'Novi Sad','2026-02-06 10:12:44','2026-02-06 10:12:44'),(4,'Kragujevac','2026-02-06 10:12:44','2026-02-06 10:12:44'),(5,'Subotica','2026-02-06 10:12:44','2026-02-06 10:12:44'),(6,'Čačak','2026-02-06 10:12:44','2026-02-06 10:12:44'),(7,'Pančevo','2026-02-06 10:12:44','2026-02-06 10:12:44'),(8,'Niš','2026-02-06 10:12:44','2026-02-06 10:12:44'),(9,'Leskovac','2026-02-06 10:12:44','2026-02-06 10:12:44'),(10,'Užice','2026-02-06 10:12:44','2026-02-06 10:12:44'),(11,'Kruševac','2026-02-06 16:22:32','2026-02-06 16:22:32'),(12,'Ćuprija','2026-02-06 16:22:32','2026-02-06 16:22:32'),(13,'Vršac','2026-02-06 17:38:57','2026-02-06 17:38:57'),(14,'Zaječar','2026-02-06 17:38:57','2026-02-06 17:38:57');
/*!40000 ALTER TABLE `mesto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `narudzbina`
--

LOCK TABLES `narudzbina` WRITE;
/*!40000 ALTER TABLE `narudzbina` DISABLE KEYS */;
INSERT INTO `narudzbina` VALUES (1,2,'2023-01-10','10:15:00',400.00),(2,3,'2023-03-12','12:30:00',6750.00),(3,4,'2023-06-05','14:45:00',9025.00),(4,5,'2023-09-18','18:20:00',1200.00),(5,6,'2024-01-22','09:10:00',6000.00),(6,7,'2024-04-11','16:00:00',16740.00),(7,8,'2024-07-30','20:40:00',6600.00),(8,9,'2024-10-03','11:50:00',50600.00),(9,10,'2025-02-14','13:25:00',650.00),(10,1,'2025-05-21','19:35:00',28690.00),(11,11,'2026-02-06','16:40:00',1080.00),(12,12,'2026-02-06','16:45:00',4275.00),(13,13,'2026-02-06','17:40:00',3000.00),(14,14,'2026-02-06','17:45:00',405.00);
/*!40000 ALTER TABLE `narudzbina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `recenzija`
--

LOCK TABLES `recenzija` WRITE;
/*!40000 ALTER TABLE `recenzija` DISABLE KEYS */;
INSERT INTO `recenzija` VALUES (1,10,5,'Slika je prelepa uživo.','2025-05-22','19:50:00'),(2,1,5,'Odlična čokolada!','2023-01-12','12:05:00'),(3,1,2,'Nije mi legla, preslatka.','2026-02-08','21:11:00'),(3,2,4,'Jakna je topla, ali malo skuplja.','2023-03-13','13:10:00'),(4,1,4,'Dobra, ali nije moj favorit.','2026-02-08','21:15:00'),(4,3,5,'Patike su super za trčanje.','2023-06-06','15:20:00'),(5,4,3,'Priča je okej, ali nije moj fazon.','2023-09-19','18:55:00'),(6,5,5,'Tegovi vrh kvalitet.','2024-01-23','10:10:00'),(7,6,4,'Zadovoljni smo stolom.','2024-04-12','16:25:00'),(8,7,4,'Lutka je slatka, detetu se sviđa.','2024-07-31','20:55:00'),(9,8,5,'Laptop radi brzo, prezadovoljna.','2024-10-04','12:30:00'),(10,9,2,'Šampon mi nije baš odgovarao.','2025-02-15','13:40:00'),(11,11,5,'Punjač radi savršeno u kolima.','2026-02-06','16:48:00'),(12,12,4,'Mikser dobar za svakodnevnu upotrebu.','2026-02-06','16:50:00'),(13,13,5,'Tegovi kvalitetni i praktični.','2026-02-06','17:48:00'),(14,14,4,'Čistač ok, miris malo jak.','2026-02-06','17:50:00');
/*!40000 ALTER TABLE `recenzija` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `stavka`
--

LOCK TABLES `stavka` WRITE;
/*!40000 ALTER TABLE `stavka` DISABLE KEYS */;
INSERT INTO `stavka` VALUES (1,1,200.00,2),(2,2,6750.00,1),(3,3,9025.00,1),(4,4,1200.00,1),(5,5,6000.00,1),(6,6,16740.00,1),(7,7,2200.00,3),(8,8,50600.00,1),(9,9,650.00,1),(10,10,28690.00,1),(11,11,1080.00,1),(12,12,4275.00,1),(13,13,3000.00,1),(14,14,405.00,1);
/*!40000 ALTER TABLE `stavka` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-08 12:46:18
