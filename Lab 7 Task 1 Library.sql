Create database Library;
Use Library;

create table Member(
MemberID int primary key,
MemberName varchar(60),
Department varchar(60)
);

create table BookIssue(
IssueID int primary key,
MemberID int,
Foreign key (MemberID) references Member (MemberID),
BookTitle varchar(60),
IssueDate date,
FineAmount int
);

Insert into Member Values
(1,'Amna','Finance'),
(2,'Aroosa','HR'),
(3,'Babar','Finance'),
(4,'Lara','Marketing'),
(5,'Zain','Finance'),
(6,'Mahnoor','HR'),
(7,'Bisma','Technical'),
(8,'Haroon','Marketing');

insert into BookIssue values
(1,1,'Kite Runner','2022-10-02',1800),
(2,4,'Database Systems','2026-10-26',2100),
(3,2,'Web Development','2025-02-26',5500),
(4,3,'Peer e Kamil','2026-11-03',4500),
(5,5,'A Thousand Splendid Suns','2018-09-13',1500),
(6,7,'The Little Hours','2026-07-16',2000),
(7,4,'The Little Hours','2023-05-01',3000),
(8,1,'The Reluctant Fundamentalist','2026-12-28',1700),
(9,5,'Web Development','2026-02-06',1500),
(10,5,'Python Programming','2026-02-05',1500);

SELECT Member.MemberName,BookIssue.BookTitle FROM Member
INNER JOIN BookIssue ON Member.MemberID = BookIssue.MemberID;

SELECT Member.MemberID,Member.MemberName, Member.Department, BookIssue.BookTitle FROM Member
LEFT JOIN BookIssue ON Member.MemberID = BookIssue.MemberID;

SELECT Member.MemberID, Member.MemberName, BookIssue.IssueID, BookIssue.BookTitle, BookIssue.IssueDate,
BookIssue.FineAmount FROM Member
RIGHT JOIN BookIssue ON Member.MemberID = BookIssue.MemberID;

SELECT Member.MemberName, BookIssue.BookTitle FROM Member
CROSS JOIN BookIssue;

SELECT Member.MemberName, BookIssue.BookTitle, BookIssue.FineAmount FROM Member
INNER JOIN BookIssue ON Member.MemberID = BookIssue.MemberID
WHERE BookIssue.FineAmount > 500;

SELECT Member.MemberID, Member.MemberName, COUNT(BookIssue.IssueID) AS TotalBooksIssued FROM Member
LEFT JOIN BookIssue ON Member.MemberID = BookIssue.MemberID
GROUP BY Member.MemberID, Member.MemberName
ORDER BY Member.MemberID;

SELECT Member.MemberID, Member.MemberName, SUM(BookIssue.FineAmount) AS TotalFine FROM Member
LEFT JOIN BookIssue ON Member.MemberID = BookIssue.MemberID
GROUP BY Member.MemberID, Member.MemberName
ORDER BY Member.MemberID;

SELECT Member.MemberID, Member.MemberName, COUNT(BookIssue.IssueID) AS TotalBooksIssued FROM Member
INNER JOIN BookIssue ON Member.MemberID = BookIssue.MemberID
GROUP BY Member.MemberID, Member.MemberName
HAVING COUNT(BookIssue.IssueID) > 1
ORDER BY Member.MemberID;
