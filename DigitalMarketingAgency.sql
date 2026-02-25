-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Client`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Client` (
  `ClientID` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(100) NOT NULL,
  `Email` VARCHAR(120) NULL,
  `Phone` VARCHAR(20) NULL,
  PRIMARY KEY (`ClientID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Campaign`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Campaign` (
  `CampaignID` INT NOT NULL AUTO_INCREMENT,
  `ClientID` INT NOT NULL,
  `Name` VARCHAR(120) NOT NULL,
  `StartDate` DATE NULL,
  `EndDate` DATE NULL,
  `Status` VARCHAR(30) NULL,
  `Budget` DECIMAL(10,2) NULL,
  INDEX `fk_campaign_client _idx` (`ClientID` ASC) VISIBLE,
  CONSTRAINT `fk_campaign_client `
    FOREIGN KEY (`ClientID`)
    REFERENCES `mydb`.`Client` (`ClientID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Service`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Service` (
  `ServiceID` INT NOT NULL AUTO_INCREMENT,
  `ServiceName` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ServiceID`),
  UNIQUE INDEX `ServiceName_UNIQUE` (`ServiceName` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Invoice`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Invoice` (
  `InvoiceID` INT NOT NULL AUTO_INCREMENT,
  `ClientID` INT NOT NULL,
  `CampaignID` INT NULL,
  `InvoiceDate` DATE NOT NULL,
  `DueDate` DATE NULL,
  `TotalAmount` DECIMAL(10,2) NOT NULL,
  `Status` VARCHAR(30) NULL,
  PRIMARY KEY (`InvoiceID`),
  INDEX `fk_invoice_client_idx` (`ClientID` ASC) VISIBLE,
  INDEX `fk_invoice_campaign_idx` (`CampaignID` ASC) VISIBLE,
  CONSTRAINT `fk_invoice_client`
    FOREIGN KEY (`ClientID`)
    REFERENCES `mydb`.`Client` (`ClientID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_invoice_campaign`
    FOREIGN KEY (`CampaignID`)
    REFERENCES `mydb`.`Campaign` (`CampaignID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`CampaignService`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`CampaignService` (
  `CampaignID` INT NOT NULL,
  `ServiceID` INT NOT NULL,
  PRIMARY KEY (`CampaignID`, `ServiceID`),
  INDEX `fk_cs_service_idx` (`ServiceID` ASC) VISIBLE,
  CONSTRAINT `fk_cs_campaign`
    FOREIGN KEY (`CampaignID`)
    REFERENCES `mydb`.`Campaign` (`CampaignID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cs_service`
    FOREIGN KEY (`ServiceID`)
    REFERENCES `mydb`.`Service` (`ServiceID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`category`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`category` (
  `category_id` INT NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`category_id`));


-- -----------------------------------------------------
-- Table `mydb`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`user` (
  `username` VARCHAR(16) NOT NULL,
  `email` VARCHAR(255) NULL,
  `password` VARCHAR(32) NOT NULL,
  `create_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP);


-- -----------------------------------------------------
-- Table `mydb`.`timestamps`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`timestamps` (
  `create_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` TIMESTAMP NULL);


-- -----------------------------------------------------
-- Table `mydb`.`timestamps_1`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`timestamps_1` (
  `create_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` TIMESTAMP NULL);


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
