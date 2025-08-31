-- ==============================
-- Hospital Management System (Extended Version with Balanced Data)
-- ==============================

USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'HospitalDB')
BEGIN
    ALTER DATABASE HospitalDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HospitalDB;
END
GO

CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO

-- Patients
CREATE TABLE Patients (
    patient_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    age INT,
    gender NVARCHAR(10),
    phone NVARCHAR(20) UNIQUE,
    address NVARCHAR(200)
);
GO

-- Departments
CREATE TABLE Departments (
    dept_id INT IDENTITY(1,1) PRIMARY KEY,
    dept_name NVARCHAR(100) NOT NULL
);
GO

-- Doctors
CREATE TABLE Doctors (
    doctor_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    specialization NVARCHAR(100),
    phone NVARCHAR(20) UNIQUE,
    dept_id INT FOREIGN KEY REFERENCES Departments(dept_id)
);
GO

-- Nurses
CREATE TABLE Nurses (
    nurse_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(20) UNIQUE,
    dept_id INT FOREIGN KEY REFERENCES Departments(dept_id)
);
GO

-- Rooms
CREATE TABLE Rooms (
    room_id INT IDENTITY(1,1) PRIMARY KEY,
    room_number NVARCHAR(10) UNIQUE NOT NULL,
    type NVARCHAR(50),
    status NVARCHAR(20) CHECK (status IN ('Available','Occupied'))
);
GO

-- Admissions
CREATE TABLE Admissions (
    admission_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT FOREIGN KEY REFERENCES Patients(patient_id),
    room_id INT FOREIGN KEY REFERENCES Rooms(room_id),
    admission_date DATE,
    discharge_date DATE
);
GO

-- Appointments
CREATE TABLE Appointments (
    appointment_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT FOREIGN KEY REFERENCES Patients(patient_id),
    doctor_id INT FOREIGN KEY REFERENCES Doctors(doctor_id),
    date DATE,
    time TIME,
    status NVARCHAR(20) CHECK (status IN ('Scheduled','Completed','Cancelled'))
);
GO

-- Bills
CREATE TABLE Bills (
    bill_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT FOREIGN KEY REFERENCES Patients(patient_id),
    amount DECIMAL(10,2),
    date DATE
);
GO

-- Medications
CREATE TABLE Medications (
    med_id INT IDENTITY(1,1) PRIMARY KEY,
    med_name NVARCHAR(100),
    dosage NVARCHAR(50)
);
GO

-- Patient Medications
CREATE TABLE PatientMedications (
    patient_id INT FOREIGN KEY REFERENCES Patients(patient_id),
    med_id INT FOREIGN KEY REFERENCES Medications(med_id),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (patient_id, med_id)
);
GO

-- ==============================
-- Insert Sample Data
-- ==============================

-- Patients (Balanced Male/Female)
INSERT INTO Patients (name, age, gender, phone, address) VALUES
('Ali Ahmed', 30, 'Male', '0101234567', 'Cairo'),
('Sara Mohamed', 25, 'Female', '0109876543', 'Alexandria'),
('Omar Hassan', 40, 'Male', '0102222333', 'Giza'),
('Nour Adel', 35, 'Female', '0115555666', 'Cairo'),
('Youssef Ibrahim', 50, 'Male', '0121111222', 'Mansoura'),
('Mariam Nabil', 28, 'Female', '0107777888', 'Aswan'),
('Hany Magdy', 60, 'Male', '0129999000', 'Tanta'),
('Fatma Khaled', 32, 'Female', '0104444555', 'Ismailia'),
('Mahmoud Reda', 45, 'Male', '0106666777', 'Cairo'),
('Laila Saad', 22, 'Female', '0113333444', 'Alexandria');
GO

-- Departments
INSERT INTO Departments (dept_name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology'),
('Oncology'),
('Emergency');
GO

-- Doctors (Male + Female)
INSERT INTO Doctors (name, specialization, phone, dept_id) VALUES
('Dr. Hossam', 'Cardiology', '0123456789', 1),
('Dr. Mona', 'Neurology', '0112233445', 2),
('Dr. Karim', 'Orthopedics', '0109876123', 3),
('Dr. Salma', 'Pediatrics', '0104567890', 4),
('Dr. Wael', 'Dermatology', '0109999888', 5),
('Dr. Dina', 'Oncology', '0128888777', 6),
('Dr. Tamer', 'Emergency', '0111111000', 7),
('Dr. Nour', 'Cardiology', '0102222444', 1);
GO

-- Nurses (Male + Female)
INSERT INTO Nurses (name, phone, dept_id) VALUES
('Nurse Layla', '0103333444', 1),
('Nurse Ahmed', '0101111222', 2),
('Nurse Mariam', '0122222333', 3),
('Nurse Salwa', '0105555666', 4),
('Nurse Hoda', '0108888999', 7),
('Nurse Samir', '0101212121', 5),
('Nurse Dalia', '0107777999', 6);
GO

-- Rooms
INSERT INTO Rooms (room_number, type, status) VALUES
('101', 'Single', 'Available'),
('102', 'Double', 'Occupied'),
('103', 'ICU', 'Occupied'),
('201', 'Single', 'Available'),
('202', 'Double', 'Available'),
('203', 'ICU', 'Occupied'),
('301', 'Single', 'Available');
GO

-- Admissions
INSERT INTO Admissions (patient_id, room_id, admission_date, discharge_date) VALUES
(1, 2, '2025-08-28', NULL),
(2, 1, '2025-08-30', '2025-09-02'),
(5, 3, '2025-08-29', NULL),
(7, 6, '2025-08-27', NULL);
GO

-- Appointments
INSERT INTO Appointments (patient_id, doctor_id, date, time, status) VALUES
(1, 1, '2025-09-01', '10:00:00', 'Scheduled'),
(2, 2, '2025-09-02', '11:30:00', 'Completed'),
(3, 3, '2025-09-03', '09:15:00', 'Scheduled'),
(4, 4, '2025-09-04', '14:00:00', 'Cancelled'),
(5, 5, '2025-09-05', '15:30:00', 'Scheduled'),
(6, 6, '2025-09-06', '12:00:00', 'Scheduled'),
(7, 7, '2025-09-07', '08:00:00', 'Scheduled'),
(8, 8, '2025-09-08', '13:45:00', 'Scheduled'),
(9, 1, '2025-09-09', '11:00:00', 'Scheduled'),
(10, 2, '2025-09-10', '16:00:00', 'Scheduled');
GO

-- Bills
INSERT INTO Bills (patient_id, amount, date) VALUES
(1, 500.00, '2025-09-01'),
(2, 300.00, '2025-09-02'),
(3, 700.00, '2025-09-03'),
(5, 1200.00, '2025-09-05'),
(6, 400.00, '2025-09-06'),
(7, 850.00, '2025-09-07'),
(9, 950.00, '2025-09-09');
GO

-- Medications
INSERT INTO Medications (med_name, dosage) VALUES
('Aspirin', '100mg'),
('Ibuprofen', '200mg'),
('Paracetamol', '500mg'),
('Amoxicillin', '250mg'),
('Metformin', '850mg');
GO

-- Patient Medications
INSERT INTO PatientMedications (patient_id, med_id, start_date, end_date) VALUES
(1, 1, '2025-08-25', '2025-09-05'),
(2, 2, '2025-08-28', NULL),
(3, 3, '2025-08-30', '2025-09-10'),
(5, 4, '2025-08-29', NULL),
(7, 5, '2025-08-27', NULL);
GO

-- ==============================
-- Example Queries
-- ==============================

-- All appointments with patient and doctor
SELECT a.appointment_id, p.name AS patient, d.name AS doctor, a.date, a.time, a.status
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;
GO

-- Patients and their medications
SELECT p.name AS Patient, m.med_name, m.dosage, pm.start_date, pm.end_date
FROM PatientMedications pm
JOIN Patients p ON pm.patient_id = p.patient_id
JOIN Medications m ON pm.med_id = m.med_id;
GO

-- Room occupancy
SELECT r.room_number, r.type, r.status, p.name AS Patient
FROM Rooms r
LEFT JOIN Admissions a ON r.room_id = a.room_id AND a.discharge_date IS NULL
LEFT JOIN Patients p ON a.patient_id = p.patient_id;
GO

-- Bills summary
SELECT p.name, SUM(b.amount) AS total_bills
FROM Bills b
JOIN Patients p ON b.patient_id = p.patient_id
GROUP BY p.name;
GO
