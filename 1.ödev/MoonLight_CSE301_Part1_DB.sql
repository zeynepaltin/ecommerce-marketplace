-- =====================================================================
-- CSE 301 Database Management - Fall 2026
-- Project Part 1: Database Creation and Initial Data (SQL Initialization File)
-- Project : Multi-Vendor E-Commerce Marketplace
-- Group   : Moon Light
--
-- Group Members (Name Surname - Student Number):
--   Mehmet Çolaker        - 220610028
--   Emre Sefa Kazan       - 230610019
--   Ahmet Yasin Akyüz     - 230610015
--   Hüseyin Gürses        - 230610029
--   Zeynep Sümeyra Altın  - 230610005
--   Ulaş Budak            - 25060902060
--
-- Target DBMS : MySQL 8.0 (InnoDB, utf8mb4)
-- Contents    : 1) database creation, 2) 15 tables with PK / FK / UNIQUE /
--               CHECK constraints, 3) INSERT statements (at least 100 rows
--               per table).
-- Note        : The script drops and re-creates the ecommerce_marketplace
--               database, so it can be executed repeatedly from scratch.
--               All demo accounts use the password 'Demo1234!' (stored as
--               bcrypt hashes in Users.PasswordHash).
-- =====================================================================

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS ecommerce_marketplace;
CREATE DATABASE ecommerce_marketplace
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE ecommerce_marketplace;

-- ---------------------------------------------------------------------
-- 1. TABLE DEFINITIONS AND CONSTRAINTS
-- ---------------------------------------------------------------------

CREATE TABLE `Users` (
  `UserID` INT NOT NULL AUTO_INCREMENT,
  `Email` VARCHAR(100) NOT NULL,
  `PasswordHash` VARCHAR(255) NOT NULL,
  `Role` ENUM('CUSTOMER','SELLER','ADMIN') NOT NULL,
  `Status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE (`Email`)
) ENGINE=InnoDB;

CREATE TABLE `Customer` (
  `CustomerID` INT NOT NULL AUTO_INCREMENT,
  `UserID` INT NOT NULL,
  `FullName` VARCHAR(100) NOT NULL,
  `Phone` VARCHAR(20),
  PRIMARY KEY (`CustomerID`),
  UNIQUE (`UserID`),
  CONSTRAINT `fk_customer_userid` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`)
) ENGINE=InnoDB;

CREATE TABLE `Seller` (
  `SellerID` INT NOT NULL AUTO_INCREMENT,
  `UserID` INT NOT NULL,
  `StoreName` VARCHAR(100) NOT NULL,
  `Status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`SellerID`),
  UNIQUE (`UserID`),
  CONSTRAINT `fk_seller_userid` FOREIGN KEY (`UserID`) REFERENCES `Users` (`UserID`)
) ENGINE=InnoDB;
