CREATE DATABASE hospital1;
USE hospital1;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(255)
);

INSERT INTO Patients (Full_Name, Phone, Age, Address)
SELECT 
    CONCAT('Patient ', t1.table_name, t2.table_name),
    LPAD(FLOOR(RAND()*1000000), 10, '0'),
    FLOOR(RAND()*100),
    'Ho Chi Minh City'
FROM information_schema.tables t1,
     information_schema.tables t2
LIMIT 500000;

EXPLAIN ANALYZE 
SELECT * FROM Patients WHERE Phone = '0000001000';

INSERT INTO Patients (Full_Name, Phone, Age, Address)
SELECT 
    CONCAT('New Patient ', RAND()),
    LPAD(FLOOR(RAND()*1000000), 10, '0'),
    FLOOR(RAND()*100),
    'Ha Noi'
FROM information_schema.tables
LIMIT 1000;

CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN ANALYZE 
SELECT * FROM Patients WHERE Phone = '0000001000';

INSERT INTO Patients (Full_Name, Phone, Age, Address)
SELECT 
    CONCAT('New Patient ', RAND()),
    LPAD(FLOOR(RAND()*1000000), 10, '0'),
    FLOOR(RAND()*100),
    'Ha Noi'
FROM information_schema.tables
LIMIT 1000;