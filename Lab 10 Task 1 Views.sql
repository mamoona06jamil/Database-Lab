CREATE DATABASE ViewLabDB; 
USE ViewLabDB; 

CREATE TABLE Student ( 
StudentID INT PRIMARY KEY, 
StudentName VARCHAR(50), 
Department VARCHAR(50), 
Marks INT 
); 
CREATE TABLE Enrollment ( 
EnrollmentID INT PRIMARY KEY, 
StudentID INT, 
CourseName VARCHAR(50), 
Fee INT, 
FOREIGN KEY (StudentID) REFERENCES Student(StudentID) 
); 

INSERT INTO Student VALUES 
(1, 'Ali', 'Computer Science', 85), 
(2, 'Sara', 'Information Technology', 92), 
(3, 'Ahmed', 'Computer Science', 74), 
(4, 'Ayesha', 'Software Engineering', 88), 
(5, 'Hina', 'Information Technology', 67), 
(6, 'Usman', 'Software Engineering', 79); 

INSERT INTO Enrollment VALUES 
(101, 1, 'Database Systems', 15000), 
(102, 2, 'Machine Learning', 18000), 
(103, 1, 'Web Development', 12000), 
(104, 3, 'Database Systems', 15000), 
(105, 5, 'Cyber Security', 20000); 

SELECT * FROM Student; 
SELECT * FROM Enrollment; 

-- 1
Create View StudentBasicInfo AS SELECT StudentID, StudentName, Department From Student;
-- 2
CREATE VIEW TopStudents AS SELECT StudentID, StudentName, Marks FROM Student WHERE Marks >= 85;
-- 3
SELECT * FROM StudentBasicInfo; 
SELECT * FROM TopStudents; 
-- 4
SELECT * From StudentBasicInfo Where Department = 'Computer Science';
-- 5
CREATE OR REPLACE VIEW StudentBasicInfo AS SELECT StudentID, StudentName, Department, Marks FROM Student;
SELECT * FROM StudentBasicInfo;
-- 6
CREATE VIEW StudentView AS SELECT StudentID, StudentName FROM Student;
UPDATE StudentView SET StudentName = 'Usman Mukhtar' WHERE StudentID = 6;
SELECT * FROM StudentView;
SELECT * FROM Student;
-- 7
CREATE VIEW StudentFeeView AS SELECT Student.StudentName, Enrollment.CourseName, Enrollment.Fee FROM Student
INNER JOIN Enrollment ON Student.StudentID = Enrollment.StudentID;
SELECT * FROM StudentFeeView;
-- 8
SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';
-- 9
DROP VIEW TopStudents;
SELECT * FROM Student;
SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';