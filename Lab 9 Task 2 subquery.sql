Use Subquery;

Create Table Employee (
EmployeeID int primary key,
EmpName varchar(50),
Department varchar(50),
Salary int);

Insert into Employee Values
(1,'Amna','Finance',153000),
(2,'Aroosa','HR',212000),
(3,'Babar','Finance',130400),
(4,'Lara','Marketing',22000),
(5,'Zain','Finance',150000),
(6,'Mahnoor','HR',170800),
(7,'Bisma','Technical',190000),
(8,'Haroon','Marketing',60000);

Select EmployeeID,EmpName From Employee where Salary > (Select Avg(Salary) from Employee);
Select EmployeeID,EmpName From Employee where Salary = (Select Max(Salary) from Employee);
Select * From Employee where Salary <(Select Min(Salary) from Employee where Department ='HR');
Select * From Employee where Department IN (Select Department from Employee where Salary > 100000);
Select Distinct e1.Department from Employee e1 where exists (Select  1 from Employee e2 where e2.department = e1.department AND e2.salary < 50000 );
Select * From Employee e1 where salary > ( Select avg(e2.salary) from employee e2 where e2.department = e1.department );
Select * From Employee where salary > ALL (Select salary from employee where department = 'HR' );
Select * From Employee where salary = ( Select min(salary) from employee);