Create database CollegeDB;
Use CollegeDB;

Create table Course (
CourseID int auto_increment primary key,
CourseName varchar(50),
CreditHours int,
Department varchar(80));

Insert into Course (CourseName,CreditHours,Department) values
('Programming Fundamentals',3,'SE'),
('Data Structures',3,'CS'),
('Operating Systems', 4, 'CS'),
('Software Engineering', 3, 'SE'),
('Computer Networks', 3, 'IT'),
('Artificial Intelligence', 4, 'AI');

CREATE INDEX idx_course_department ON Course(Department);
CREATE UNIQUE INDEX idx_course_name_unique ON Course(CourseName);
CREATE INDEX idx_course_department_credithours ON Course(Department, CreditHours);

SHOW INDEX FROM Course;

EXPLAIN SELECT * FROM Course WHERE Department = 'Computer Science';

DROP INDEX idx_course_department ON Course;
SHOW INDEX FROM Course;

-- Lab Task 2

Create Table EmployeeIndex (
EmployeeID INT  PRIMARY KEY,
EmployeeName VARCHAR(100),
Department VARCHAR(100),
Email VARCHAR(150),
Salary DECIMAL(10,2));

INSERT INTO EmployeeIndex VALUES
(1, 'Ali Khan', 'Computer Science', 'ali@example.com', 85000.00),
(2, 'Sara Ahmed', 'Software Engineering', 'sara@example.com', 90000.00),
(3, 'Usman Malik', 'Information Technology', 'usman@example.com', 75000.00),
(4, 'Ayesha Raza', 'Computer Science', 'ayesha@example.com', 95000.00),
(5, 'Hamza Shah', 'Software Engineering', 'hamza@example.com', 88000.00),
(6, 'Fatima Noor', 'Information Technology', 'fatima@example.com', 80000.00);

CREATE INDEX idx_employee_salary ON EmployeeIndex(Salary);
Show Index FROM EmployeeIndex;

CREATE UNIQUE INDEX idx_employee_email_unique ON EmployeeIndex(Email);
Show Index FROM EmployeeIndex;

CREATE INDEX idx_employee_department_salary ON EmployeeIndex(Department, Salary);

Show Index FROM EmployeeIndex;

DROP INDEX idx_employee_salary ON EmployeeIndex;
SHOW INDEX FROM EmployeeIndex;