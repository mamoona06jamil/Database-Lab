USE ViewLabDB;

CREATE TABLE Employee (
EmployeeID INT PRIMARY KEY,
EmployeeName VARCHAR(50),
Department VARCHAR(50),
Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(1, 'Ahmed', 'IT', 95000),
(2, 'Sara', 'HR', 65000),
(3, 'Ali', 'IT', 85000),
(4, 'Ayesha', 'Finance', 90000),
(5, 'Usman', 'HR', 75000),
(6, 'Hina', 'Finance', 82000),
(7, 'Bilal', 'IT', 110000),
(8, 'Fatima', 'Marketing', 70000);

-- 10
CREATE VIEW EmployeeBasicInfo AS SELECT EmployeeID, EmployeeName, Department FROM Employee;
-- 11
CREATE VIEW HighSalaryEmployees AS SELECT EmployeeID, EmployeeName, Department,
Salary FROM Employee WHERE Salary > 80000;
-- 12
SELECT * FROM HighSalaryEmployees;
-- 13
CREATE VIEW DepartmentEmployees AS SELECT EmployeeID, EmployeeName, Department, Salary FROM Employee
WHERE Department = 'IT';
SELECT * FROM DepartmentEmployees;
-- 14
CREATE OR REPLACE VIEW EmployeeBasicInfo AS SELECT EmployeeID, EmployeeName, Department,Salary FROM Employee;
SELECT * FROM EmployeeBasicInfo;
-- 15
CREATE OR REPLACE VIEW EmployeeSalaryView AS SELECT EmployeeID, EmployeeName, Salary FROM Employee;
UPDATE EmployeeSalaryView SET Salary = 100000 WHERE EmployeeID = 1;
SELECT * FROM EmployeeSalaryView;
SELECT * FROM Employee;
-- 16
CREATE VIEW DepartmentAverageSalary AS SELECT Department, AVG(Salary) AS AverageSalary FROM Employee
GROUP BY Department;
SELECT * FROM DepartmentAverageSalary;
-- 17
SHOW CREATE VIEW EmployeeBasicInfo;
-- 18
DROP VIEW IF EXISTS DepartmentEmployees;
SELECT * FROM Employee;
SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';