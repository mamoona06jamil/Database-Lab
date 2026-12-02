Use CompanyDB;

Create table Emp(
EmployeeID int primary key,
EmployeeName varchar (50),
Department varchar(50),
Salary int);

Insert into Emp Values
(1,'Amna','Finance',15000),
(2,'Aroosa','HR',25000),
(3,'Babar','Finance',10000),
(4,'Lara','Marketing',20000),
(5,'Zain','Finance',15000),
(6,'Mahnoor','HR',17000),
(7,'Bisma','Technical',19000),
(8,'Haroon','Marketing',8000);

Select* from Emp;
Select Count(*) AS TotalEmp from Emp;
Select SUM(Salary) AS TotalSalary from Emp;
Select AVG(Salary) AS AverageSalary from Emp;
Select MIN(Salary) AS MinimumSalary from Emp;
Select Max(Salary) AS MaximumSalary from Emp;

Select Count(*) AS TotalEmp from Emp where Department = 'HR';
Select AVG(Salary) AS AverageSalary from Emp where Department = 'Marketing';