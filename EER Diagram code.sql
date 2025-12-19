MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema blinkit_simple
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema blinkit_simple
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `blinkit_simple` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `blinkit_simple` ;

-- -----------------------------------------------------
-- Table `blinkit_simple`.`customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`customer` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `customer_name` VARCHAR(50) NULL DEFAULT NULL,
  `phone_no` CHAR(10) NULL DEFAULT NULL,
  `email` VARCHAR(60) NULL DEFAULT NULL,
  PRIMARY KEY (`customer_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`address`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`address` (
  `address_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NULL DEFAULT NULL,
  `city` VARCHAR(40) NULL DEFAULT NULL,
  `pincode` CHAR(6) NULL DEFAULT NULL,
  PRIMARY KEY (`address_id`),
  INDEX `customer_id` (`customer_id` ASC) VISIBLE,
  CONSTRAINT `address_ibfk_1`
    FOREIGN KEY (`customer_id`)
    REFERENCES `blinkit_simple`.`customer` (`customer_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`store`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`store` (
  `store_id` INT NOT NULL AUTO_INCREMENT,
  `store_name` VARCHAR(50) NULL DEFAULT NULL,
  `city` VARCHAR(40) NULL DEFAULT NULL,
  PRIMARY KEY (`store_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`orders` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NULL DEFAULT NULL,
  `store_id` INT NULL DEFAULT NULL,
  `order_date` DATE NULL DEFAULT NULL,
  `total_amount` DECIMAL(8,2) NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `customer_id` (`customer_id` ASC) VISIBLE,
  INDEX `store_id` (`store_id` ASC) VISIBLE,
  CONSTRAINT `orders_ibfk_1`
    FOREIGN KEY (`customer_id`)
    REFERENCES `blinkit_simple`.`customer` (`customer_id`),
  CONSTRAINT `orders_ibfk_2`
    FOREIGN KEY (`store_id`)
    REFERENCES `blinkit_simple`.`store` (`store_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`delivery_partner`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`delivery_partner` (
  `partner_id` INT NOT NULL AUTO_INCREMENT,
  `partner_name` VARCHAR(50) NULL DEFAULT NULL,
  `phone_no` CHAR(10) NULL DEFAULT NULL,
  PRIMARY KEY (`partner_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`delivery_assignment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`delivery_assignment` (
  `order_id` INT NOT NULL,
  `partner_id` INT NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `partner_id` (`partner_id` ASC) VISIBLE,
  CONSTRAINT `delivery_assignment_ibfk_1`
    FOREIGN KEY (`order_id`)
    REFERENCES `blinkit_simple`.`orders` (`order_id`),
  CONSTRAINT `delivery_assignment_ibfk_2`
    FOREIGN KEY (`partner_id`)
    REFERENCES `blinkit_simple`.`delivery_partner` (`partner_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`product`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`product` (
  `product_id` INT NOT NULL AUTO_INCREMENT,
  `product_name` VARCHAR(50) NULL DEFAULT NULL,
  `price` DECIMAL(6,2) NULL DEFAULT NULL,
  PRIMARY KEY (`product_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`order_item`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`order_item` (
  `order_id` INT NOT NULL,
  `product_id` INT NOT NULL,
  `quantity` INT NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`, `product_id`),
  INDEX `product_id` (`product_id` ASC) VISIBLE,
  CONSTRAINT `order_item_ibfk_1`
    FOREIGN KEY (`order_id`)
    REFERENCES `blinkit_simple`.`orders` (`order_id`),
  CONSTRAINT `order_item_ibfk_2`
    FOREIGN KEY (`product_id`)
    REFERENCES `blinkit_simple`.`product` (`product_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `blinkit_simple`.`store_inventory`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `blinkit_simple`.`store_inventory` (
  `store_id` INT NOT NULL,
  `product_id` INT NOT NULL,
  `quantity` INT NULL DEFAULT NULL,
  PRIMARY KEY (`store_id`, `product_id`),
  INDEX `product_id` (`product_id` ASC) VISIBLE,
  CONSTRAINT `store_inventory_ibfk_1`
    FOREIGN KEY (`store_id`)
    REFERENCES `blinkit_simple`.`store` (`store_id`),
  CONSTRAINT `store_inventory_ibfk_2`
    FOREIGN KEY (`product_id`)
    REFERENCES `blinkit_simple`.`product` (`product_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;