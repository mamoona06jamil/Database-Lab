CREATE database UniversityDB;
USE UniversityDB;
CREATE table Students (
StudentID INT primary key,
FName VARCHAR(50),
LName VARCHAR(50),
Department VARCHAR(50),
Semester int,
CGPA decimal(3,2));

insert into Students values 
(11,'Sara','Ali','Coordinate System',3,3.23),
(12,'Bisma','Fatih','History',4,3.65),
(13,'Aisha','Khan','Mechanical Engineering',1,2.8),
(14,'Aroosa','Malik','Software Engineering',4,3.1),
(15,'Amina','Salim','Computer Science',6,4.0);

select *FROM Students;
select FName,Department,CGPA
From Students;

Select *
From Students
Where Department = 'Computer Science';

Select *
From Students
Where CGPA > 3.0;

Insert Into Students
values
(16,'Hasan','Fahim','Computer Science',5,3.33),
(17,'Lyba','Latif','Software Engineering',2,2.92),
(18,'Ali','Noor','History',3,3.58);

SELECT * From Students;
