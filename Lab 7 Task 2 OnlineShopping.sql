CREATE DATABASE OnlineShopping;
USE OnlineShopping;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE OrderDetails (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductName VARCHAR(100),
    OrderDate DATE,
    OrderAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

INSERT INTO Customer VALUES
(1, 'Ali', 'Lahore'),
(2, 'Ayesha', 'Karachi'),
(3, 'Ahmed', 'Islamabad'),
(4, 'Fatima', 'Peshawar'),
(5, 'Usman', 'Quetta'),
(6, 'Zainab', 'Multan'),
(7, 'Hamza', 'Faisalabad'),
(8, 'Sara', 'Rawalpindi');

INSERT INTO OrderDetails VALUES
(101, 1, 'Laptop', '2026-01-05', 85000),
(102, 2, 'Smartphone', '2026-01-10', 65000),
(103, 1, 'Headphones', '2026-01-15', 5000),
(104, 3, 'Keyboard', '2026-01-18', 3500),
(105, 4, 'Monitor', '2026-01-20', 25000),
(106, 2, 'Smartwatch', '2026-02-01', 12000),
(107, 5, 'Tablet', '2026-02-05', 40000),
(108, 1, 'Mouse', '2026-02-10', 2000),
(109, 3, 'Printer', '2026-02-15', 18000),
(110, 4, 'Gaming Chair', '2026-02-20', 30000);

SELECT Customer.CustomerName, OrderDetails.ProductName FROM Customer
INNER JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID;

SELECT Customer.CustomerID, Customer.CustomerName, Customer.City, OrderDetails.ProductName,
OrderDetails.OrderAmount FROM Customer
LEFT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID;

SELECT Customer.CustomerName, OrderDetails.OrderID, OrderDetails.ProductName, OrderDetails.OrderAmount
FROM Customer
RIGHT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID;

SELECT Customer.CustomerName, OrderDetails.ProductName FROM Customer
CROSS JOIN OrderDetails;

SELECT Customer.CustomerName, OrderDetails.ProductName, OrderDetails.OrderAmount FROM Customer
INNER JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
WHERE OrderDetails.OrderAmount > 10000;

SELECT Customer.CustomerID, Customer.CustomerName, SUM(OrderDetails.OrderAmount) AS TotalSpent
FROM Customer
LEFT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
GROUP BY Customer.CustomerID, Customer.CustomerName;

SELECT Customer.CustomerID, Customer.CustomerName, COUNT(OrderDetails.OrderID) AS TotalOrders
FROM Customer
LEFT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
GROUP BY Customer.CustomerID, Customer.CustomerName;

SELECT Customer.CustomerID, Customer.CustomerName, SUM(OrderDetails.OrderAmount) AS TotalSpent
FROM Customer
INNER JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
GROUP BY Customer.CustomerID, Customer.CustomerName
HAVING SUM(OrderDetails.OrderAmount) > 25000;

SELECT Customer.CustomerID, Customer.CustomerName, SUM(OrderDetails.OrderAmount) AS TotalSpent
FROM Customer
LEFT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
GROUP BY Customer.CustomerID, Customer.CustomerName
ORDER BY TotalSpent DESC;

SELECT Customer.CustomerID, Customer.CustomerName, Customer.City
FROM Customer
LEFT JOIN OrderDetails ON Customer.CustomerID = OrderDetails.CustomerID
WHERE OrderDetails.OrderID IS NULL;