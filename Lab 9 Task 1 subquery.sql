Create database Subquery;
Use Subquery;

Create Table Student(
StdID int primary key,
StdName varchar (50),
Department varchar (50),
Marks int);

Insert into Student values
(1,'Ali','CS',19),
(2,'Fariha','SE',29),
(3,'Amber','DPT',78),
(4,'Amna','IT',98),
(5,'Bisma','CS',85),
(6,'Agha','SE',46),
(7,'Farhana','AI',54),
(8,'Esra','SE',88);

Select* from Student;

Select StdName,Marks From Student where Marks > (Select Avg(Marks) from Student);
Select StdName,Marks From Student where Marks = (Select Max(Marks) from Student);
Select StdName,Marks From Student where Marks < (Select Avg(Marks) from Student);
Select StdName,Department From Student where Department IN (Select Department from Student where Marks > 85);
Select Distinct s.Department From Student s where exists (Select 1 from Student x where x.Department = s.Department AND x.Marks < 70);
Select s.StdName, s.Department, s.Marks From Student s where s.Marks>(Select Avg(x.Marks) From Student x where x.Department = s.Department);
Select StdName, Marks from Student where Marks>All (Select Marks From Student where Department = 'CS');
Select StdName, Marks from Student where Marks = (Select Min(Marks) From Student);

