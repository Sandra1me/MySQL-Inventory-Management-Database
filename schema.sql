-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema company_inventory
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema company_inventory
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `company_inventory` DEFAULT CHARACTER SET utf8 ;
USE `company_inventory` ;

-- -----------------------------------------------------
-- Table `company_inventory`.`categories`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `company_inventory`.`categories` (
  `id_category` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_category`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `company_inventory`.`suppliers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `company_inventory`.`suppliers` (
  `id_supplier` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `telephone` VARCHAR(20) NULL,
  `country` VARCHAR(50) NULL,
  PRIMARY KEY (`id_supplier`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `company_inventory`.`products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `company_inventory`.`products` (
  `id_product` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `stock` INT NOT NULL,
  `id_category` INT NULL,
  `id_supplier` INT NULL,
  PRIMARY KEY (`id_product`),
  INDEX `id_category_idx` (`id_category` ASC) VISIBLE,
  INDEX `id_supplier_idx` (`id_supplier` ASC) VISIBLE,
  CONSTRAINT `id_category`
    FOREIGN KEY (`id_category`)
    REFERENCES `company_inventory`.`categories` (`id_category`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `id_supplier`
    FOREIGN KEY (`id_supplier`)
    REFERENCES `company_inventory`.`suppliers` (`id_supplier`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
