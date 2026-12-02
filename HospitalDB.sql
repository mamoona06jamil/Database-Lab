Create database HospitalDB;
Use HospitalDB;

Create Table Patient (
PatientID int primary key,
PatientName varchar (50),
Age int,
Gender varchar (50),
TreatmentCost int);

Insert into Patient Values
(1,'Amna Shafiq',20,'Female',20000),
(2,'Ulfat Ahmed',25,'Male',22340),
(3,'Zulfiqar Feroz',39,'Male',123450),
(4,'Umerah Ahmed',40,'Female',1500),
(5,'Bisma Yasir',19,'Female',250000),
(6,'Aroosa Feroz',25,'Female',20000),
(7,'Raheel Ilyaz',20,'Male',1000),
(8,'Munira Saad',32,'Female',15000);
Select* from Patient;

Select Count(*) AS TotalPatient from Patient;
Select SUM(TreatmentCost) AS TotalTreatmentCost from Patient
Select AVG(TreatmentCost) AS TotalTreatmentCost from Patient;
Select MIN(TreatmentCost) AS MinimumTreatmentCost from Patient;

Select Count(*) AS TotalPatient from Patient where Gender = 'Female';
Select AVG(TreatmentCost) AS AverageTreatmentCost from Patient where Age>40;