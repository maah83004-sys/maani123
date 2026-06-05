-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: May 23, 2026 at 03:17 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `silvercaredb`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `AccountID` int(11) NOT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  `Role` varchar(50) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `AdminID` int(11) DEFAULT NULL,
  `DoctorID` int(11) DEFAULT NULL,
  `PharmacyID` int(11) DEFAULT NULL,
  `EmergencyStaffID` int(11) DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`AccountID`, `Email`, `PasswordHash`, `Role`, `UserID`, `AdminID`, `DoctorID`, `PharmacyID`, `EmergencyStaffID`, `CreatedAt`) VALUES
(1, 'admin@silvercare.local', '$2y$10$vrEjgWlU7Qu3iE1pPSlZHO3Ft9/VwAwEwtlnysHzo747sqTSpzPKK', 'admin', NULL, 1, NULL, NULL, NULL, '2026-04-20 05:16:34'),
(2, 'doctor@silvercare.local', '$2y$10$vrEjgWlU7Qu3iE1pPSlZHO3Ft9/VwAwEwtlnysHzo747sqTSpzPKK', 'doctor', NULL, NULL, 1, NULL, NULL, '2026-04-20 05:16:46'),
(3, 'pharmacy@silvercare.local', '$2y$10$vrEjgWlU7Qu3iE1pPSlZHO3Ft9/VwAwEwtlnysHzo747sqTSpzPKK', 'pharmacy', NULL, NULL, NULL, 1, NULL, '2026-04-20 05:16:46'),
(7, 'simy@mailinator.com', '$2y$10$5RT1wvmm2m1E6K5rcYOc5eR8RsbzF107U3W2AM3s6ZIRAY/W2mq56', 'doctor', NULL, NULL, 7, NULL, NULL, '2026-04-20 05:24:18'),
(8, 'vydu@mailinator.com', '$2y$10$.U5Vo98ev44JGvPx2YJovOkmrJ33Tnd5caFXMHpP0blo./iZvd..2', 'user', 2, NULL, NULL, NULL, NULL, '2026-04-20 05:30:15');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `AdminID` int(11) NOT NULL,
  `FullName` varchar(150) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`AdminID`, `FullName`, `Email`, `PasswordHash`) VALUES
(1, 'System Admin', 'admin@silvercare.local', '$2y$10$QA.ibcJLXyCdQdgZuK2UB.beDqLtW931pSxZKwuc08BkaatbBUlxy');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `AppointmentID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `DoctorID` int(11) DEFAULT NULL,
  `AppointmentDate` datetime DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `Notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`AppointmentID`, `UserID`, `DoctorID`, `AppointmentDate`, `Status`, `Notes`) VALUES
(1, 2, 7, '2026-04-20 00:31:00', 'pending', 'i need an appointment.');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `DoctorID` int(11) NOT NULL,
  `FullName` varchar(150) DEFAULT NULL,
  `Specialty` varchar(100) DEFAULT NULL,
  `Phone` varchar(50) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`DoctorID`, `FullName`, `Specialty`, `Phone`, `Email`) VALUES
(1, 'Dr. Sarah Ahmed', 'Cardiology', '+96890001001', 'sarah.ahmed@silvercare.local'),
(2, 'Dr. Imran Patel', 'General Medicine', '+96890001002', 'imran.patel@silvercare.local'),
(3, 'Dr. Laila Noor', 'Neurology', '+96890001003', 'laila.noor@silvercare.local'),
(4, 'Dr. Sarah Ahmed', 'Cardiology', '+96890001001', 'sarah.ahmed@silvercare.local'),
(5, 'Dr. Imran Patel', 'General Medicine', '+96890001002', 'imran.patel@silvercare.local'),
(6, 'Dr. Laila Noor', 'Neurology', '+96890001003', 'laila.noor@silvercare.local'),
(7, 'Sydnee Branch', 'skin', '1723055103', 'simy@mailinator.com');

-- --------------------------------------------------------

--
-- Table structure for table `emergencies`
--

CREATE TABLE `emergencies` (
  `EmergencyID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `Location` text DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emergencies`
--

INSERT INTO `emergencies` (`EmergencyID`, `UserID`, `Location`, `Status`, `CreatedAt`) VALUES
(1, 2, 'Muscat', 'pending', '2026-04-20 05:33:10');

-- --------------------------------------------------------

--
-- Table structure for table `emergencystaff`
--

CREATE TABLE `emergencystaff` (
  `EmergencyStaffID` int(11) NOT NULL,
  `FullName` varchar(150) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Phone` varchar(50) DEFAULT NULL,
  `ServiceName` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emergencystaff`
--

INSERT INTO `emergencystaff` (`EmergencyStaffID`, `FullName`, `Email`, `Phone`, `ServiceName`) VALUES
(1, 'Rapid Response Team', 'emergency@silvercare.local', '+96890003001', 'Muscat Emergency Service');

-- --------------------------------------------------------

--
-- Table structure for table `medications`
--

CREATE TABLE `medications` (
  `MedicationID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `Name` varchar(150) DEFAULT NULL,
  `Dosage` varchar(100) DEFAULT NULL,
  `ScheduleTime` datetime DEFAULT NULL,
  `Notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medications`
--

INSERT INTO `medications` (`MedicationID`, `UserID`, `Name`, `Dosage`, `ScheduleTime`, `Notes`) VALUES
(1, 2, 'pandul', '3 time', '2026-04-20 09:31:00', 'use it for 5 days');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `MessageID` int(11) NOT NULL,
  `SenderID` int(11) DEFAULT NULL,
  `ReceiverID` int(11) DEFAULT NULL,
  `MessageText` text DEFAULT NULL,
  `SentAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`MessageID`, `SenderID`, `ReceiverID`, `MessageText`, `SentAt`) VALUES
(1, 2, 1, 'how was your day', '2026-04-20 05:32:53');

-- --------------------------------------------------------

--
-- Table structure for table `pharmacies`
--

CREATE TABLE `pharmacies` (
  `PharmacyID` int(11) NOT NULL,
  `Name` varchar(150) DEFAULT NULL,
  `Location` text DEFAULT NULL,
  `Phone` varchar(50) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharmacies`
--

INSERT INTO `pharmacies` (`PharmacyID`, `Name`, `Location`, `Phone`, `Email`) VALUES
(1, 'Silver Line Pharmacy', 'Muscat', '+96890002001', NULL),
(2, 'CarePlus Pharmacy', 'Seeb', '+96890002002', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `PrescriptionID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `DoctorID` int(11) DEFAULT NULL,
  `PharmacyID` int(11) DEFAULT NULL,
  `MedicationDetails` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`PrescriptionID`, `UserID`, `DoctorID`, `PharmacyID`, `MedicationDetails`, `CreatedAt`) VALUES
(1, 2, 7, 2, 'voltaren', '2026-04-20 05:32:36');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `ReportID` int(11) NOT NULL,
  `AdminID` int(11) DEFAULT NULL,
  `Title` varchar(200) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `FullName` varchar(150) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `PasswordHash` varchar(255) DEFAULT NULL,
  `Phone` varchar(50) DEFAULT NULL,
  `Address` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `FullName`, `Email`, `PasswordHash`, `Phone`, `Address`, `CreatedAt`) VALUES
(1, 'admin', 'admin@hotmail.com', '$2y$10$vrEjgWlU7Qu3iE1pPSlZHO3Ft9/VwAwEwtlnysHzo747sqTSpzPKK', '99999999', 'Oman\r\nMuscat', '2026-04-20 04:46:49'),
(2, 'Daphne Roberson', 'vydu@mailinator.com', '$2y$10$aKrsMSj1ZMK.zpyTEGOY/.Jxjrh81EcXgEQydGk3awKjApUzD7BEG', '+1 (256) 955-9761', 'Blanditiis aliqua U', '2026-04-20 05:30:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`AccountID`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `AdminID` (`AdminID`),
  ADD KEY `DoctorID` (`DoctorID`),
  ADD KEY `PharmacyID` (`PharmacyID`),
  ADD KEY `EmergencyStaffID` (`EmergencyStaffID`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`AdminID`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`AppointmentID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `DoctorID` (`DoctorID`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`DoctorID`);

--
-- Indexes for table `emergencies`
--
ALTER TABLE `emergencies`
  ADD PRIMARY KEY (`EmergencyID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `emergencystaff`
--
ALTER TABLE `emergencystaff`
  ADD PRIMARY KEY (`EmergencyStaffID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `medications`
--
ALTER TABLE `medications`
  ADD PRIMARY KEY (`MedicationID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`MessageID`),
  ADD KEY `SenderID` (`SenderID`),
  ADD KEY `ReceiverID` (`ReceiverID`);

--
-- Indexes for table `pharmacies`
--
ALTER TABLE `pharmacies`
  ADD PRIMARY KEY (`PharmacyID`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`PrescriptionID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `DoctorID` (`DoctorID`),
  ADD KEY `PharmacyID` (`PharmacyID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`ReportID`),
  ADD KEY `AdminID` (`AdminID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `AccountID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `AdminID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `AppointmentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `DoctorID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `emergencies`
--
ALTER TABLE `emergencies`
  MODIFY `EmergencyID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `emergencystaff`
--
ALTER TABLE `emergencystaff`
  MODIFY `EmergencyStaffID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `medications`
--
ALTER TABLE `medications`
  MODIFY `MedicationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `MessageID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pharmacies`
--
ALTER TABLE `pharmacies`
  MODIFY `PharmacyID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `PrescriptionID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `ReportID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE,
  ADD CONSTRAINT `accounts_ibfk_2` FOREIGN KEY (`AdminID`) REFERENCES `admins` (`AdminID`) ON DELETE CASCADE,
  ADD CONSTRAINT `accounts_ibfk_3` FOREIGN KEY (`DoctorID`) REFERENCES `doctors` (`DoctorID`) ON DELETE CASCADE,
  ADD CONSTRAINT `accounts_ibfk_4` FOREIGN KEY (`PharmacyID`) REFERENCES `pharmacies` (`PharmacyID`) ON DELETE CASCADE,
  ADD CONSTRAINT `accounts_ibfk_5` FOREIGN KEY (`EmergencyStaffID`) REFERENCES `emergencystaff` (`EmergencyStaffID`) ON DELETE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`DoctorID`) REFERENCES `doctors` (`DoctorID`) ON DELETE SET NULL;

--
-- Constraints for table `emergencies`
--
ALTER TABLE `emergencies`
  ADD CONSTRAINT `emergencies_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;

--
-- Constraints for table `medications`
--
ALTER TABLE `medications`
  ADD CONSTRAINT `medications_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`SenderID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`ReceiverID`) REFERENCES `users` (`UserID`);

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`DoctorID`) REFERENCES `doctors` (`DoctorID`),
  ADD CONSTRAINT `prescriptions_ibfk_3` FOREIGN KEY (`PharmacyID`) REFERENCES `pharmacies` (`PharmacyID`);

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`AdminID`) REFERENCES `admins` (`AdminID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
