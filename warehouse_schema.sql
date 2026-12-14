CREATE DATABASE  IF NOT EXISTS `warehouse` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `warehouse`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: warehouse
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `dim_customer`
--

DROP TABLE IF EXISTS `dim_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_customer` (
  `customer_key` int NOT NULL AUTO_INCREMENT,
  `customer_id` smallint unsigned NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `full_name` varchar(91) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `create_date` date NOT NULL,
  `district` varchar(20) NOT NULL,
  `city` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `valid_from` date NOT NULL,
  `valid_to` date NOT NULL DEFAULT '9999-12-31',
  `is_current` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`customer_key`),
  UNIQUE KEY `uq_dim_customer_version` (`customer_id`,`valid_from`),
  KEY `idx_dim_customer_current` (`customer_id`,`is_current`),
  KEY `idx_dim_customer_country` (`country`),
  CONSTRAINT `chk_dim_customer_flags` CHECK (((`is_active` in (0,1)) and (`is_current` in (0,1)))),
  CONSTRAINT `chk_dim_customer_validity` CHECK ((`valid_to` >= `valid_from`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_date`
--

DROP TABLE IF EXISTS `dim_date`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_date` (
  `date_key` int NOT NULL,
  `full_date` date NOT NULL,
  `day_of_month` tinyint unsigned NOT NULL,
  `day_name` varchar(10) NOT NULL,
  `day_of_week` tinyint unsigned NOT NULL,
  `week_of_year` tinyint unsigned NOT NULL,
  `month_number` tinyint unsigned NOT NULL,
  `month_name` varchar(10) NOT NULL,
  `quarter_number` tinyint unsigned NOT NULL,
  `year_number` smallint unsigned NOT NULL,
  `is_weekend` tinyint(1) NOT NULL DEFAULT '0',
  `is_data_period` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`date_key`),
  UNIQUE KEY `uq_dim_date_full_date` (`full_date`),
  CONSTRAINT `chk_dim_date_flags` CHECK (((`is_weekend` in (0,1)) and (`is_data_period` in (0,1))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_film`
--

DROP TABLE IF EXISTS `dim_film`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_film` (
  `film_key` int NOT NULL AUTO_INCREMENT,
  `film_id` smallint unsigned NOT NULL,
  `title` varchar(128) NOT NULL,
  `category_name` varchar(25) NOT NULL,
  `language_name` varchar(20) NOT NULL,
  `release_year` smallint DEFAULT NULL,
  `rating` varchar(5) DEFAULT NULL,
  `rental_duration` tinyint unsigned NOT NULL,
  `rental_rate` decimal(4,2) NOT NULL,
  `film_length` smallint unsigned DEFAULT NULL,
  `replacement_cost` decimal(5,2) NOT NULL,
  `special_features` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`film_key`),
  UNIQUE KEY `uq_dim_film_film_id` (`film_id`),
  KEY `idx_dim_film_category` (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_staff`
--

DROP TABLE IF EXISTS `dim_staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_staff` (
  `staff_key` int NOT NULL AUTO_INCREMENT,
  `staff_id` tinyint unsigned NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `full_name` varchar(91) NOT NULL,
  `store_id` tinyint unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`staff_key`),
  UNIQUE KEY `uq_dim_staff_staff_id` (`staff_id`),
  CONSTRAINT `chk_dim_staff_active` CHECK ((`is_active` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dim_store`
--

DROP TABLE IF EXISTS `dim_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_store` (
  `store_key` int NOT NULL AUTO_INCREMENT,
  `store_id` tinyint unsigned NOT NULL,
  `manager_name` varchar(91) NOT NULL,
  `address` varchar(50) NOT NULL,
  `district` varchar(20) NOT NULL,
  `city` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `postal_code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`store_key`),
  UNIQUE KEY `uq_dim_store_store_id` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fact_inventory`
--

DROP TABLE IF EXISTS `fact_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_inventory` (
  `inventory_fact_key` int NOT NULL AUTO_INCREMENT,
  `snapshot_date` int NOT NULL,
  `film_ID` int NOT NULL,
  `store_ID` int NOT NULL,
  `total_copies` int NOT NULL DEFAULT '0',
  `available_copies` int NOT NULL DEFAULT '0',
  `rented_copies` int NOT NULL DEFAULT '0',
  `overdue_copies` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`inventory_fact_key`),
  UNIQUE KEY `uq_inventory_snapshot_grain` (`snapshot_date`,`film_ID`,`store_ID`),
  KEY `idx_inventory_film_store` (`film_ID`,`store_ID`),
  KEY `fk_inventory_store` (`store_ID`),
  CONSTRAINT `fk_inventory_film` FOREIGN KEY (`film_ID`) REFERENCES `dim_film` (`film_key`),
  CONSTRAINT `fk_inventory_snapshot_date` FOREIGN KEY (`snapshot_date`) REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_inventory_store` FOREIGN KEY (`store_ID`) REFERENCES `dim_store` (`store_key`),
  CONSTRAINT `chk_inventory_balance` CHECK ((`total_copies` = (`available_copies` + `rented_copies`))),
  CONSTRAINT `chk_inventory_non_negative` CHECK (((`total_copies` >= 0) and (`available_copies` >= 0) and (`rented_copies` >= 0) and (`overdue_copies` >= 0))),
  CONSTRAINT `chk_inventory_overdue` CHECK ((`overdue_copies` <= `rented_copies`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fact_payment`
--

DROP TABLE IF EXISTS `fact_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_payment` (
  `payment_fact_key` int NOT NULL AUTO_INCREMENT,
  `payment_ID` int NOT NULL,
  `rental_ID` int DEFAULT NULL,
  `customer_ID` int NOT NULL,
  `staff_ID` int NOT NULL,
  `rental_staff_ID` int NOT NULL,
  `store_ID` int NOT NULL,
  `film_ID` int NOT NULL,
  `payment_date` int NOT NULL,
  `payment_amount` decimal(5,2) NOT NULL,
  `base_fee` decimal(5,2) NOT NULL DEFAULT '0.00',
  `late_fee` decimal(5,2) NOT NULL DEFAULT '0.00',
  `payment_count` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`payment_fact_key`),
  UNIQUE KEY `uq_payment_payment_id` (`payment_ID`),
  KEY `idx_payment_rental_id` (`rental_ID`),
  KEY `fk_payment_customer` (`customer_ID`),
  KEY `fk_payment_staff` (`staff_ID`),
  KEY `fk_payment_rental_staff` (`rental_staff_ID`),
  KEY `fk_payment_store` (`store_ID`),
  KEY `fk_payment_film` (`film_ID`),
  KEY `fk_payment_date` (`payment_date`),
  CONSTRAINT `fk_payment_customer` FOREIGN KEY (`customer_ID`) REFERENCES `dim_customer` (`customer_key`),
  CONSTRAINT `fk_payment_date` FOREIGN KEY (`payment_date`) REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_payment_film` FOREIGN KEY (`film_ID`) REFERENCES `dim_film` (`film_key`),
  CONSTRAINT `fk_payment_rental_staff` FOREIGN KEY (`rental_staff_ID`) REFERENCES `dim_staff` (`staff_key`),
  CONSTRAINT `fk_payment_staff` FOREIGN KEY (`staff_ID`) REFERENCES `dim_staff` (`staff_key`),
  CONSTRAINT `fk_payment_store` FOREIGN KEY (`store_ID`) REFERENCES `dim_store` (`store_key`),
  CONSTRAINT `chk_payment_amounts` CHECK (((`payment_amount` >= 0) and (`base_fee` >= 0) and (`late_fee` >= 0))),
  CONSTRAINT `chk_payment_count` CHECK ((`payment_count` = 1)),
  CONSTRAINT `chk_payment_split` CHECK ((`payment_amount` = (`base_fee` + `late_fee`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fact_rental_lifecycle`
--

DROP TABLE IF EXISTS `fact_rental_lifecycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_rental_lifecycle` (
  `rental_fact_key` int NOT NULL AUTO_INCREMENT,
  `rental_id` int NOT NULL,
  `customer_ID` int NOT NULL,
  `film_ID` int NOT NULL,
  `store_ID` int NOT NULL,
  `home_store_ID` int NOT NULL,
  `staff_ID` int NOT NULL,
  `rental_date` int NOT NULL,
  `due_date` int NOT NULL,
  `return_date` int NOT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT '0',
  `is_returned` tinyint(1) NOT NULL DEFAULT '0',
  `rent_duration` decimal(7,2) DEFAULT NULL,
  `days_overdue` decimal(7,2) DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`rental_fact_key`),
  UNIQUE KEY `uq_rental_lifecycle_rental_id` (`rental_id`),
  KEY `fk_lifecycle_customer` (`customer_ID`),
  KEY `fk_lifecycle_film` (`film_ID`),
  KEY `fk_lifecycle_store` (`store_ID`),
  KEY `fk_lifecycle_home_store` (`home_store_ID`),
  KEY `fk_lifecycle_staff` (`staff_ID`),
  KEY `fk_lifecycle_rental_date` (`rental_date`),
  KEY `fk_lifecycle_due_date` (`due_date`),
  KEY `fk_lifecycle_return_date` (`return_date`),
  CONSTRAINT `fk_lifecycle_customer` FOREIGN KEY (`customer_ID`) REFERENCES `dim_customer` (`customer_key`),
  CONSTRAINT `fk_lifecycle_due_date` FOREIGN KEY (`due_date`) REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_lifecycle_film` FOREIGN KEY (`film_ID`) REFERENCES `dim_film` (`film_key`),
  CONSTRAINT `fk_lifecycle_home_store` FOREIGN KEY (`home_store_ID`) REFERENCES `dim_store` (`store_key`),
  CONSTRAINT `fk_lifecycle_rental_date` FOREIGN KEY (`rental_date`) REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_lifecycle_return_date` FOREIGN KEY (`return_date`) REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_lifecycle_staff` FOREIGN KEY (`staff_ID`) REFERENCES `dim_staff` (`staff_key`),
  CONSTRAINT `fk_lifecycle_store` FOREIGN KEY (`store_ID`) REFERENCES `dim_store` (`store_key`),
  CONSTRAINT `chk_lifecycle_flags` CHECK (((`is_late` in (0,1)) and (`is_returned` in (0,1)))),
  CONSTRAINT `chk_lifecycle_non_negative` CHECK ((((`rent_duration` is null) or (`rent_duration` >= 0)) and ((`days_overdue` is null) or (`days_overdue` >= 0)))),
  CONSTRAINT `chk_lifecycle_open_rental` CHECK (((`is_returned` = 1) or ((`is_late` = 0) and (`rent_duration` is null) and (`days_overdue` is null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
--
-- Reserved rows required by the ETL (Open date, Unknown members)
--

INSERT INTO `dim_date`
    (`date_key`, `full_date`, `day_of_month`, `day_name`, `day_of_week`, `week_of_year`,
     `month_number`, `month_name`, `quarter_number`, `year_number`, `is_weekend`, `is_data_period`)
VALUES
    (99991231, '9999-12-31', 31, 'Open', 0, 0, 12, 'Open', 4, 9999, 0, 0);

INSERT INTO `dim_film`
    (`film_key`, `film_id`, `title`, `category_name`, `language_name`, `release_year`, `rating`,
     `rental_duration`, `rental_rate`, `film_length`, `replacement_cost`, `special_features`)
VALUES
    (-1, 0, 'Unknown', 'Unknown', 'Unknown', NULL, NULL, 0, 0.00, NULL, 0.00, NULL);

INSERT INTO `dim_store`
    (`store_key`, `store_id`, `manager_name`, `address`, `district`, `city`, `country`, `postal_code`)
VALUES
    (-1, 0, 'Unknown', 'Unknown', 'Unknown', 'Unknown', 'Unknown', NULL);

INSERT INTO `dim_staff`
    (`staff_key`, `staff_id`, `first_name`, `last_name`, `full_name`, `store_id`, `is_active`)
VALUES
    (-1, 0, 'Unknown', 'Unknown', 'Unknown', 0, 0);

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 21:35:17
