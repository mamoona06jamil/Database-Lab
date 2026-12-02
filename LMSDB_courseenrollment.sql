Create database LMSDB;
Use LMSDB;

CREATE TABLE CourseEnrollment (
    EnrollmentID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    InstructorName VARCHAR(50),
    StudentName VARCHAR(50),
    EnrollmentStatus VARCHAR(30),
    Fee int
);

INSERT INTO CourseEnrollment Values
(1, 'Database Systems', 'Mr. Ahmed', 'Ali Khan', 'Enrolled', 30000),
(2, 'Database Systems', 'Mr. Ahmed', 'Sara Ali', 'Enrolled', 35000),
(3, 'Database Systems', 'Mr. Ahmed', 'Usman Shah', 'Completed', 40000),
(4, 'Web Development', 'Ms. Sana', 'Ayesha Noor', 'Enrolled', 25000),
(5, 'Web Development', 'Ms. Sana', 'Hamza Malik', 'Completed', 30000),
(6, 'Web Development', 'Ms. Sana', 'Fatima Khan', 'Enrolled', 20000),
(7, 'Python Programming', 'Mr. Bilal', 'Zain Ali', 'Enrolled', 45000),
(8, 'Python Programming', 'Mr. Bilal', 'Hira Ahmed', 'Completed', 50000),
(9, 'Graphic Design', 'Ms. Noor', 'Bilal Hussain', 'Enrolled', 15000),
(10, 'Graphic Design', 'Ms. Noor', 'Maha Iqbal', 'Completed', 20000);

SELECT * FROM CourseEnrollment;

SELECT CourseName, COUNT(*) AS TotalStudents, 
SUM(Fee) AS TotalEnrollmentFee,
AVG(Fee) AS AverageFee,
MAX(Fee) AS HighestFee,
MIN(Fee) AS LowestFee
FROM CourseEnrollment
GROUP BY CourseName
HAVING COUNT(*) > 2 OR SUM(Fee) > 100000;

