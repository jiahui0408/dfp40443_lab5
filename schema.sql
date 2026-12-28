CREATE DATABASE IF NOT EXISTS `lab_loan`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `lab_loan`;

DROP TABLE IF EXISTS `maintenance`;
DROP TABLE IF EXISTS `loan_items`;
DROP TABLE IF EXISTS `loans`;
DROP TABLE IF EXISTS `equipment`;
DROP TABLE IF EXISTS `categories`;

CREATE TABLE `categories` (
  `category_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uq_categories_name` (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `equipment` (
  `equipment_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` INT UNSIGNED NOT NULL,
  `asset_code` VARCHAR(30) NOT NULL,
  `equipment_name` VARCHAR(120) NOT NULL,
  `total_qty` INT NOT NULL DEFAULT 1,
  `available_qty` INT NOT NULL DEFAULT 1,
  `status` VARCHAR(30) NOT NULL DEFAULT 'available',
  PRIMARY KEY (`equipment_id`),
  UNIQUE KEY `uq_equipment_asset_code` (`asset_code`),
  KEY `idx_equipment_category` (`category_id`),
  CONSTRAINT `fk_equipment_category`
    FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_equipment_total_qty` CHECK (`total_qty` >= 0),
  CONSTRAINT `chk_equipment_available_qty` CHECK (`available_qty` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `loans` (
  `loan_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `borrower_name` VARCHAR(120) NOT NULL,
  `staff_no` VARCHAR(30) NOT NULL,
  `loan_date` DATE NOT NULL,
  `due_date` DATE NOT NULL,
  `return_date` DATE DEFAULT NULL,
  `status` VARCHAR(20) NOT NULL DEFAULT 'borrowed',
  PRIMARY KEY (`loan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `loan_items` (
  `loan_id` INT UNSIGNED NOT NULL,
  `equipment_id` INT UNSIGNED NOT NULL,
  `quantity` INT NOT NULL DEFAULT 1,
  PRIMARY KEY (`loan_id`, `equipment_id`),
  KEY `idx_loan_items_equipment` (`equipment_id`),
  CONSTRAINT `fk_loan_items_loan`
    FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_loan_items_equipment`
    FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_loan_items_qty` CHECK (`quantity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `maintenance` (
  `maintenance_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `equipment_id` INT UNSIGNED NOT NULL,
  `maintenance_date` DATE NOT NULL,
  `issue_desc` VARCHAR(255) NOT NULL,
  `cost` DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  `status` VARCHAR(30) NOT NULL DEFAULT 'completed',
  PRIMARY KEY (`maintenance_id`),
  KEY `idx_maintenance_equipment` (`equipment_id`),
  CONSTRAINT `fk_maintenance_equipment`
    FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_maintenance_cost` CHECK (`cost` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;