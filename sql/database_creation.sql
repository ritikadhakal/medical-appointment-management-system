-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema MedicalAppointment
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema MedicalAppointment
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `MedicalAppointment` DEFAULT CHARACTER SET utf8 ;
USE `MedicalAppointment` ;

-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Patient`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Patient` (
  `idPatient` INT NOT NULL,
  `Fullname` VARCHAR(50) NOT NULL,
  `Gender` VARCHAR(50) NOT NULL,
  `Age` INT NOT NULL,
  `Handcap` TINYINT NOT NULL,
  `Scholarship` TINYINT NOT NULL,
  `Address` VARCHAR(255) NOT NULL,
  `Contactnumber` VARCHAR(30) NOT NULL,
  `Patientcol1` VARCHAR(45) NULL,
  PRIMARY KEY (`idPatient`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Medical Record`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Medical Record` (
  `idMedical Record` INT NOT NULL,
  `Diagnosis` VARCHAR(50) NOT NULL,
  `Treatment` VARCHAR(50) NOT NULL,
  `Medical Recordcol` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idMedical Record`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Department`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Department` (
  `idDepartment` INT NOT NULL,
  `Department_name` VARCHAR(50) NOT NULL,
  `Location` VARCHAR(50) NOT NULL,
  `Departmentcol` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idDepartment`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Doctor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Doctor` (
  `idDoctor` INT NOT NULL,
  `Fullname` VARCHAR(50) NOT NULL,
  `Specialty` VARCHAR(50) NOT NULL,
  `Available_date` DATE NOT NULL,
  `Contactnumber` VARCHAR(15) NOT NULL,
  `Medical Record_idMedical Record` INT NOT NULL,
  `Department_idDepartment` INT NOT NULL,
  PRIMARY KEY (`idDoctor`),
  INDEX `fk_Doctor_Medical Record1_idx` (`Medical Record_idMedical Record` ASC) VISIBLE,
  INDEX `fk_Doctor_Department1_idx` (`Department_idDepartment` ASC) VISIBLE,
  CONSTRAINT `fk_Doctor_Medical Record1`
    FOREIGN KEY (`Medical Record_idMedical Record`)
    REFERENCES `MedicalAppointment`.`Medical Record` (`idMedical Record`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Doctor_Department1`
    FOREIGN KEY (`Department_idDepartment`)
    REFERENCES `MedicalAppointment`.`Department` (`idDepartment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Appointment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Appointment` (
  `idAppointment` INT NOT NULL,
  `Appointment_time` VARCHAR(50) NOT NULL,
  `Showed_up` TINYINT NOT NULL,
  `Doctor_idDoctor` INT NOT NULL,
  `Appointmentcol` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idAppointment`),
  INDEX `fk_Appointment_Doctor1_idx` (`Doctor_idDoctor` ASC) VISIBLE,
  CONSTRAINT `fk_Appointment_Doctor1`
    FOREIGN KEY (`Doctor_idDoctor`)
    REFERENCES `MedicalAppointment`.`Doctor` (`idDoctor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MedicalAppointment`.`Patient_has_Appointment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `MedicalAppointment`.`Patient_has_Appointment` (
  `Patient_idPatient` INT NOT NULL,
  `Appointment_idAppointment` INT NOT NULL,
  PRIMARY KEY (`Patient_idPatient`, `Appointment_idAppointment`),
  INDEX `fk_Patient_has_Appointment_Appointment1_idx` (`Appointment_idAppointment` ASC) VISIBLE,
  INDEX `fk_Patient_has_Appointment_Patient_idx` (`Patient_idPatient` ASC) VISIBLE,
  CONSTRAINT `fk_Patient_has_Appointment_Patient`
    FOREIGN KEY (`Patient_idPatient`)
    REFERENCES `MedicalAppointment`.`Patient` (`idPatient`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Patient_has_Appointment_Appointment1`
    FOREIGN KEY (`Appointment_idAppointment`)
    REFERENCES `MedicalAppointment`.`Appointment` (`idAppointment`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
