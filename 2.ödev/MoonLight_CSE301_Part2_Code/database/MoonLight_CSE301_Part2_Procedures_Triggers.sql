-- =====================================================================
-- CSE 301 Database Management - Fall 2026
-- Project Part 2: Stored Procedures and Triggers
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
-- Run order: 1) MoonLight_CSE301_Part1_DB.sql  (schema + sample data)
--            2) this file                       (procedures + triggers)
-- The triggers are created after the sample data has been inserted, so
-- the Part 1 rows are not processed by them a second time.
-- The web application accesses the database ONLY through the stored
-- procedures defined in this file (CALL ...).
-- =====================================================================

USE ecommerce_marketplace;
SET NAMES utf8mb4;

DELIMITER $$

-- =====================================================================
-- G. TRIGGERS
-- =====================================================================

-- T1. A customer profile may only be attached to an account with role CUSTOMER (BR2).
DROP TRIGGER IF EXISTS trg_customer_before_insert $$
CREATE TRIGGER trg_customer_before_insert BEFORE INSERT ON Customer FOR EACH ROW
BEGIN
  IF (SELECT Role FROM Users WHERE UserID = NEW.UserID) <> 'CUSTOMER' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A customer profile requires an account with role CUSTOMER.';
  END IF;
END $$

-- T2. A seller profile may only be attached to an account with role SELLER (BR2).
DROP TRIGGER IF EXISTS trg_seller_before_insert $$
CREATE TRIGGER trg_seller_before_insert BEFORE INSERT ON Seller FOR EACH ROW
BEGIN
  IF (SELECT Role FROM Users WHERE UserID = NEW.UserID) <> 'SELLER' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A seller profile requires an account with role SELLER.';
  END IF;
END $$

DELIMITER ;

-- End of file
