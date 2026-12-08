-- MySQL dump 10.13  Distrib 26.10.0, for Win64 (x86_64)
--
-- Host: localhost    Database: BOBA_SHOP
-- ------------------------------------------------------
-- Server version	26.10.0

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
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Nicole Truong'),(2,'John Snow'),(3,'Nathan Nguyen'),(4,'Kevin Garcia'),(5,'Jessica Kim'),(6,'David Tran'),(7,'Viola Hong'),(8,'Tim Cross'),(9,'Ashley Brown'),(10,'Anita Chen');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (101,'James','Chu','7147147777','FT'),(102,'Daniel','Lee','6266713450','FT'),(103,'Ethan','Chen','6192148790','PT'),(104,'Ryan','Hunter','2190865432','PT'),(105,'Nhu','Hong','9098761234','FT'),(106,'Olivia','Kim','9451110000','PT');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `inventory_item`
--

LOCK TABLES `inventory_item` WRITE;
/*!40000 ALTER TABLE `inventory_item` DISABLE KEYS */;
INSERT INTO `inventory_item` VALUES ('ING00011','St_berry Syr',25,'King Flavor Co',13.99),('INGBS005','Brown Sugar',100,'Boba Supply Co',18.99),('INGBT001','Black Tea',80,'Premium Tea Co',15.65),('INGCM003','Cond Milk',60,'Fresh Dairy Co',5.99),('INGFF012','Grapefruit',20,'Fresh Fruit Co',20.99),('INGGT003','Green Tea',60,'Premium Tea Co',16.45),('INGMC002','Matcha Powder',30,'Japan Matcha Co',29.99),('INGTP001','Tapioca Pearls',100,'Boba Supply Co',25.50),('INGTP006','Taro Powder',30,'Boba Supply Co',21.99),('INGTT008','Thai Tea',45,'Premium Tea Co',14.99),('INGWM002','Whole Milk',50,'Fresh Dairy Co',6.99),('INGWS013','White Sugar',80,'Boba Supply Co',7.99);
/*!40000 ALTER TABLE `inventory_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `menu_item`
--

LOCK TABLES `menu_item` WRITE;
/*!40000 ALTER TABLE `menu_item` DISABLE KEYS */;
INSERT INTO `menu_item` VALUES ('CMT007','Strawberry Milk Tea','Creamy milk tea with strawberry syrup',6.25),('FT0002','Grapefruit Fruit Tea','Refreshing green tea with fresh grapefruit',5.95),('GT0001','Mango Green Tea','Green tea infused with mango syrup',5.95),('MT0001','Classic Milk Tea','Black tea with creamy milk and tapioca pearls',5.50),('MT0002','Taro Milk Tea','Taro powder blended with fresh milk',6.25),('MTBS004','Brown Sugar Boba','Fresh milk with brown sugar tapioca pearls',6.75),('MTJ003','Matcha Latte','Japanese matcha with fresh milk',6.50),('TMT0005','Thai Milk Tea','Thai tea with sweetened condensed milk',5.75);
/*!40000 ALTER TABLE `menu_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES ('ORD00001','100%','Regular','Boba','MT0001',101,1),('ORD00002','50%','Less Ice',NULL,'MT0002',102,2),('ORD00003','75%','Regular','Boba','MTJ003',103,3),('ORD00004','100%','Extra','Boba','MTBS004',104,4),('ORD00005','50%','No Ice',NULL,'TMT0005',105,5),('ORD00006','25%','Less Ice','Boba','GT0001',106,6),('ORD00007','75%','Regular',NULL,'CMT007',101,7),('ORD00008','50%','Less Ice','Boba','FT0002',102,8),('ORD00009','0%','No Ice',NULL,'MTJ003',103,9),('ORD00010','100%','Regular','Boba','MT0001',104,10);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `pulls_from`
--

LOCK TABLES `pulls_from` WRITE;
/*!40000 ALTER TABLE `pulls_from` DISABLE KEYS */;
INSERT INTO `pulls_from` VALUES ('ORD00001',101),('ORD00007',101),('ORD00002',102),('ORD00008',102),('ORD00003',103),('ORD00009',103),('ORD00004',104),('ORD00010',104),('ORD00005',105),('ORD00006',106);
/*!40000 ALTER TABLE `pulls_from` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `stocks`
--

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
INSERT INTO `stocks` VALUES (104,'ING00011'),(106,'ING00011'),(102,'INGBS005'),(105,'INGBS005'),(101,'INGBT001'),(102,'INGCM003'),(104,'INGFF012'),(106,'INGFF012'),(101,'INGGT003'),(103,'INGMC002'),(101,'INGTP001'),(105,'INGTP001'),(103,'INGTP006'),(103,'INGTT008'),(102,'INGWM002'),(106,'INGWM002'),(104,'INGWS013'),(105,'INGWS013');
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08  9:28:01
