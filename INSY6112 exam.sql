DROP DATABASE IF EXISTS medical_appointments;


CREATE DATABASE medical_appointments;
USE medical_appointments;

-- Q3 1.1
CREATE TABLE Patient (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    PatientName VARCHAR(50),
    PatientSurname VARCHAR(50),
    PatientDOB DATE
);

-- 3.2
CREATE TABLE Doctor (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    DoctorName VARCHAR(50),
    DoctorSurname VARCHAR(50)
);

-- 3.3
CREATE TABLE Appointment (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    AppointmentTime TIME,
    AppointmentDuration INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- Q 3.4
INSERT INTO Patient (PatientName, PatientSurname, PatientDOB)
VALUES 
('Debbie', 'Theart', '1980-03-17'),
('Thomas', 'Duncan', '1976-08-12');

INSERT INTO Doctor (DoctorName, DoctorSurname)
VALUES 
('Zintle', 'Nukani'),
('Ravi', 'Maharaj');

INSERT INTO Appointment (PatientID, DoctorID, AppointmentDate, AppointmentTime, AppointmentDuration)
VALUES 
(1, 2, '2025-01-15', '09:00', 15),
(2, 2, '2025-01-18', '15:00', 30),
(1, 1, '2025-01-20', '10:00', 15),
(1, 2, '2025-01-21', '11:00', 15);


-- Q3.5
SELECT *
FROM Appointment
WHERE AppointmentDate BETWEEN '2025-01-16' AND '2025-01-20';

-- Q3.6
SELECT 
    p.PatientName, 
    p.PatientSurname, 
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Patient p
INNER JOIN Appointment a ON p.PatientID = a.PatientID
GROUP BY p.PatientID, p.PatientName, p.PatientSurname
ORDER BY TotalAppointments DESC;

DROP VIEW IF EXISTS PatientsWithDoctor2;

-- Q3.7
DROP VIEW IF EXISTS PatientsWithDoctor2;

CREATE VIEW PatientsWithDoctor2 AS
SELECT DISTINCT
    p.PatientID,
    p.PatientName,
    p.PatientSurname
FROM Patient p
INNER JOIN Appointment a ON p.PatientID = a.PatientID
WHERE a.DoctorID = 2
ORDER BY p.PatientSurname ASC;

SELECT * FROM PatientsWithDoctor2 ORDER BY PatientSurname ASC;

