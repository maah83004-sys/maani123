-- =========================
-- DATABASE
-- =========================
CREATE DATABASE SilverCareDB;
USE SilverCareDB;

-- =========================
-- USERS TABLE
-- =========================
CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(150),
    Email VARCHAR(150) UNIQUE,
    PasswordHash VARCHAR(255),
    Phone VARCHAR(50),
    Address TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- DOCTORS TABLE
-- =========================
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(150),
    Specialty VARCHAR(100),
    Phone VARCHAR(50),
    Email VARCHAR(150)
);

-- =========================
-- ADMINS TABLE
-- =========================
CREATE TABLE Admins (
    AdminID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(150),
    Email VARCHAR(150),
    PasswordHash VARCHAR(255)
);

-- =========================
-- PHARMACY TABLE
-- =========================
CREATE TABLE Pharmacies (
    PharmacyID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(150),
    Location TEXT,
    Phone VARCHAR(50)
);

-- =========================
-- MEDICATION TABLE
-- =========================
CREATE TABLE Medications (
    MedicationID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    Name VARCHAR(150),
    Dosage VARCHAR(100),
    ScheduleTime DATETIME,
    Notes TEXT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =========================
-- APPOINTMENTS TABLE
-- =========================
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    DoctorID INT,
    AppointmentDate DATETIME,
    Status VARCHAR(50),
    Notes TEXT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL
);

-- =========================
-- PRESCRIPTIONS TABLE
-- =========================
CREATE TABLE Prescriptions (
    PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    DoctorID INT,
    PharmacyID INT,
    MedicationDetails TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    FOREIGN KEY (PharmacyID) REFERENCES Pharmacies(PharmacyID)
);

-- =========================
-- MESSAGES TABLE
-- =========================
CREATE TABLE Messages (
    MessageID INT AUTO_INCREMENT PRIMARY KEY,
    SenderID INT,
    ReceiverID INT,
    MessageText TEXT,
    SentAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (SenderID) REFERENCES Users(UserID),
    FOREIGN KEY (ReceiverID) REFERENCES Users(UserID)
);

-- =========================
-- EMERGENCY TABLE
-- =========================
CREATE TABLE Emergencies (
    EmergencyID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    Location TEXT,
    Status VARCHAR(50),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =========================
-- REPORTS TABLE
-- =========================
CREATE TABLE Reports (
    ReportID INT AUTO_INCREMENT PRIMARY KEY,
    AdminID INT,
    Title VARCHAR(200),
    Description TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AdminID) REFERENCES Admins(AdminID)
);