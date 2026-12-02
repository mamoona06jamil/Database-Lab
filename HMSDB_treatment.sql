Create database HMSDB;
Use HMSDB;

Create table Treatment(
TreatmentID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    DoctorName VARCHAR(50),
    Department VARCHAR(50),
    TreatmentType VARCHAR(50),
    TreatmentCost int
);

INSERT INTO Treatment VALUES
(1, 'Amna Khan', 'Dr. Ahmed', 'Cardiology', 'Heart Checkup', 25000),
(2, 'Sara Ali', 'Dr. Bilal', 'Cardiology', 'ECG', 15000),
(3, 'Usman Shah', 'Dr. Ahmed', 'Cardiology', 'Heart Surgery', 80000),
(4, 'Asia Noor', 'Dr. Sana', 'Neurology', 'MRI Scan', 30000),
(5, 'Hamza Malik', 'Dr. Sana', 'Neurology', 'Brain Checkup', 12000),
(6, 'Fatima Javed', 'Dr. Sana', 'Neurology', 'EEG Test', 18000),
(7, 'Zain Ali', 'Dr. Umar', 'Orthopedics', 'Fracture Treatment', 22000),
(8, 'Hira Ahmed', 'Dr. Umar', 'Orthopedics', 'X-Ray', 5000),
(9, 'Bilal Hussain', 'Dr. Noor', 'Dermatology', 'Skin Treatment', 8000),
(10, 'Maha Iqbal', 'Dr. Noor', 'Dermatology', 'Laser Treatment', 25000);


SELECT * FROM Treatment;
SELECT Department, COUNT(*) AS TotalTreatments,
SUM(TreatmentCost) AS TotalTreatmentCost,
AVG(TreatmentCost) AS AverageTreatmentCost,
MAX(TreatmentCost) AS HighestTreatmentCost,
MIN(TreatmentCost) AS LowestTreatmentCost
FROM Treatment
GROUP BY Department
HAVING COUNT(*) > 2 OR AVG(TreatmentCost) > 20000;
