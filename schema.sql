CREATE DATABASE IF NOT EXISTS `lab_loan`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `lab_loan`;

CREATE TABLE IF NOT EXISTS `members` (
  `member_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `staff_no` VARCHAR(30) NOT NULL,
  `full_name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(120) NOT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `uq_members_staff_no` (`staff_no`),
  UNIQUE KEY `uq_members_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `categories` (
  `category_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_name` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uq_categories_name` (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `items` (
  `item_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` INT UNSIGNED NOT NULL,
  `item_code` VARCHAR(30) NOT NULL,
  `item_name` VARCHAR(120) NOT NULL,
  `total_qty` INT NOT NULL,
  `available_qty` INT NOT NULL,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `uq_items_code` (`item_code`),
  KEY `idx_items_category` (`category_id`),
  CONSTRAINT `fk_items_category`
    FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_items_total_qty` CHECK (`total_qty` >= 0),
  CONSTRAINT `chk_items_available_qty` CHECK (`available_qty` >= 0 AND `available_qty` <= `total_qty`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `loans` (
  `loan_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_id` INT UNSIGNED NOT NULL,
  `item_id` INT UNSIGNED NOT NULL,
  `loan_date` DATE NOT NULL,
  `due_date` DATE NOT NULL,
  `return_date` DATE DEFAULT NULL,
  `status` ENUM('borrowed', 'returned', 'overdue') NOT NULL DEFAULT 'borrowed',
  PRIMARY KEY (`loan_id`),
  KEY `idx_loans_member` (`member_id`),
  KEY `idx_loans_item` (`item_id`),
  CONSTRAINT `fk_loans_member`
    FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_loans_item`
    FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_loans_due_date` CHECK (`due_date` >= `loan_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;