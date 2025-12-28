-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	4.1.13-nt


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema atm
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ atm;
USE atm;

--
-- Table structure for table `atm`.`account`
--

DROP TABLE IF EXISTS `account`;
CREATE TABLE `account` (
  `name` varchar(50) default NULL,
  `address` varchar(50) default NULL,
  `email` varchar(50) default NULL,
  `phone` varchar(50) default NULL,
  `adharno` varchar(50) default NULL,
  `gender` varchar(50) default NULL,
  `balanceamt` varchar(50) default NULL,
  `password` varchar(50) default NULL,
  `accno` varchar(50) default NULL,
  `pin` varchar(50) default NULL,
  `maxamount` varchar(50) default NULL,
  `status` varchar(50) default 'unlock',
  `otp` varchar(50) default NULL,
  UNIQUE KEY `accno` (`accno`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `adharno` (`adharno`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`account`
--

/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` (`name`,`address`,`email`,`phone`,`adharno`,`gender`,`balanceamt`,`password`,`accno`,`pin`,`maxamount`,`status`,`otp`) VALUES 
 ('Ravish','shimoga','ravishkumarkl@gmail.com','9632279401','123456789012','Male','12000','1234','192230100110394','1234','1000','Active','7825'),
 ('shivu','shimoga','shivu@gmail.com','9965858554','785854785811','Male','500','1235','194587877788787','1234','1000','Active',NULL);
/*!40000 ALTER TABLE `account` ENABLE KEYS */;


--
-- Table structure for table `atm`.`accountblock`
--

DROP TABLE IF EXISTS `accountblock`;
CREATE TABLE `accountblock` (
  `accountno` varchar(50) NOT NULL default '',
  `datablock` text,
  `id` int(11) NOT NULL auto_increment,
  UNIQUE KEY `voteremail` (`accountno`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`accountblock`
--

/*!40000 ALTER TABLE `accountblock` DISABLE KEYS */;
INSERT INTO `accountblock` (`accountno`,`datablock`,`id`) VALUES 
 ('192230100110394','1653347535',3),
 ('194587877788787','434491389',2);
/*!40000 ALTER TABLE `accountblock` ENABLE KEYS */;


--
-- Table structure for table `atm`.`admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `username` varchar(50) default NULL,
  `password` varchar(50) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`admin`
--

/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` (`username`,`password`) VALUES 
 ('admin','password');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;


--
-- Table structure for table `atm`.`atm_machine`
--

DROP TABLE IF EXISTS `atm_machine`;
CREATE TABLE `atm_machine` (
  `atm_id` int(11) default NULL,
  `bank_id` varchar(50) default NULL,
  `atm_name` varchar(50) default NULL,
  `atm_branch` varchar(50) default NULL,
  `address` varchar(50) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`atm_machine`
--

/*!40000 ALTER TABLE `atm_machine` DISABLE KEYS */;
/*!40000 ALTER TABLE `atm_machine` ENABLE KEYS */;


--
-- Table structure for table `atm`.`bank`
--

DROP TABLE IF EXISTS `bank`;
CREATE TABLE `bank` (
  `bank_id` int(11) default NULL,
  `name` varchar(50) default NULL,
  `address` varchar(50) default NULL,
  `ifsc` varchar(50) default NULL,
  `phone` varchar(50) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`bank`
--

/*!40000 ALTER TABLE `bank` DISABLE KEYS */;
/*!40000 ALTER TABLE `bank` ENABLE KEYS */;


--
-- Table structure for table `atm`.`card`
--

DROP TABLE IF EXISTS `card`;
CREATE TABLE `card` (
  `acc_no` varchar(50) default NULL,
  `name` varchar(50) default NULL,
  `address` varchar(50) default NULL,
  `phone` varchar(50) default NULL,
  `card_no` varchar(50) default NULL,
  `card_type` varchar(50) default NULL,
  `balance` varchar(50) default NULL,
  `expiredate` varchar(50) default NULL,
  `pin` varchar(50) default NULL,
  UNIQUE KEY `card_no` (`card_no`),
  UNIQUE KEY `acc_no` (`acc_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`card`
--

/*!40000 ALTER TABLE `card` DISABLE KEYS */;
INSERT INTO `card` (`acc_no`,`name`,`address`,`phone`,`card_no`,`card_type`,`balance`,`expiredate`,`pin`) VALUES 
 ('12312345678905678','Ramesh','shimoga','8999399339','192772700220332','Saving','2200','2023-01-18','2233');
/*!40000 ALTER TABLE `card` ENABLE KEYS */;


--
-- Table structure for table `atm`.`deposite`
--

DROP TABLE IF EXISTS `deposite`;
CREATE TABLE `deposite` (
  `accno` varchar(50) default NULL,
  `amount` varchar(50) default NULL,
  `date` timestamp NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`deposite`
--

/*!40000 ALTER TABLE `deposite` DISABLE KEYS */;
INSERT INTO `deposite` (`accno`,`amount`,`date`) VALUES 
 ('192230100110394','1000','2023-08-12 00:22:47'),
 ('192230100110394','100','2023-08-12 00:22:47'),
 ('192230100110394','500','2023-08-12 00:22:47'),
 ('192230100110394','2000','2023-08-12 00:22:47'),
 ('192230100110397','4000','2023-08-12 00:22:47'),
 ('192230100110394','2000','2023-08-12 00:22:47'),
 ('192230100110394','2000','2023-08-12 00:22:47'),
 ('192230100110394','2000','2023-08-12 00:22:47'),
 ('192230100110394','1000','2023-08-12 00:22:47'),
 ('192230100110394','1000','2023-08-12 00:22:47'),
 ('192230100110397','200','2023-08-12 00:22:47'),
 ('192230100110397','500','2023-08-12 00:22:47'),
 ('192230100110397','500','2023-08-12 00:22:47'),
 ('192230100110397','500','2023-08-12 00:22:47'),
 ('192230100110394','5000','2024-11-04 13:15:34'),
 ('192230100110394','500','2024-12-07 17:23:50');
/*!40000 ALTER TABLE `deposite` ENABLE KEYS */;


--
-- Table structure for table `atm`.`transaction`
--

DROP TABLE IF EXISTS `transaction`;
CREATE TABLE `transaction` (
  `card_no` varchar(50) default NULL,
  `withdraw_Amount` varchar(50) default NULL,
  `id` int(11) NOT NULL auto_increment,
  `transaction_type` varchar(50) default NULL,
  `date` timestamp NULL default CURRENT_TIMESTAMP,
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`transaction`
--

/*!40000 ALTER TABLE `transaction` DISABLE KEYS */;
INSERT INTO `transaction` (`card_no`,`withdraw_Amount`,`id`,`transaction_type`,`date`) VALUES 
 ('123451234512345','200',1,'Saving','2023-01-18 23:12:08'),
 ('192772700220332','200',2,'Saving','2023-01-18 23:14:54'),
 ('192772700220332','300',3,'Saving','2023-01-18 23:16:02'),
 ('192772700220332','100',4,'Saving','2023-01-18 23:17:38'),
 ('192772700220332','100',5,'Saving','2023-01-18 23:19:11'),
 ('192772700220332','100',6,'Saving','2023-01-18 23:20:02'),
 ('192772700220332','100',7,'Saving','2023-01-18 23:21:46'),
 ('192772700220332','200',8,'Saving','2023-01-18 23:21:53'),
 ('192772700220332','100',9,'Saving','2023-01-18 23:22:15'),
 ('192772700220332','100',10,'Saving','2023-01-18 23:23:27'),
 ('123451234512345','200',11,'Saving','2023-01-18 23:27:09'),
 ('123451234512345','500',12,'Saving','2023-01-19 11:31:11'),
 ('123451234512345','100',13,'Saving','2023-01-20 13:18:41');
/*!40000 ALTER TABLE `transaction` ENABLE KEYS */;


--
-- Table structure for table `atm`.`withdraw`
--

DROP TABLE IF EXISTS `withdraw`;
CREATE TABLE `withdraw` (
  `accno` varchar(50) default NULL,
  `amount` varchar(50) default NULL,
  `date` timestamp NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atm`.`withdraw`
--

/*!40000 ALTER TABLE `withdraw` DISABLE KEYS */;
INSERT INTO `withdraw` (`accno`,`amount`,`date`) VALUES 
 ('192230100110394','100','2023-08-12 00:23:58'),
 ('192230100110394','500','2023-08-12 00:23:58'),
 ('192230100110397','500','2023-08-12 00:23:58'),
 ('192230100110397','1500','2023-08-12 00:23:58'),
 ('192230100110394','200','2023-08-12 00:23:58'),
 ('192230100110394','500','2023-08-12 00:23:58'),
 ('192230100110394','500','2023-08-12 00:23:58'),
 ('192230100110394','500','2023-08-12 00:23:58'),
 ('192230100110394','100','2023-08-16 13:04:24'),
 ('192230100110394','500','2023-08-16 13:05:53'),
 ('192230100110394','500','2023-08-16 13:06:56'),
 ('192230100110394','100','2023-08-16 14:24:30'),
 ('192230100110394','1500','2023-08-16 17:19:45'),
 ('192230100110394','2000','2023-08-23 13:13:48'),
 ('192230100110394','500','2024-11-04 13:14:56'),
 ('192230100110394','500','2024-12-07 17:25:42'),
 ('192230100110394','1500','2024-12-07 17:28:46'),
 ('192230100110394','1500','2024-12-07 17:30:28');
/*!40000 ALTER TABLE `withdraw` ENABLE KEYS */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
accountblock