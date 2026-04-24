CREATE DATABASE DataDigger;
USE DataDigger;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

INSERT INTO Customers VALUES
(1,'Alice','alice@gmail.com','Mumbai'),
(2,'Bob','bob@gmail.com','Delhi'),
(3,'Charlie','charlie@gmail.com','Ahmedabad'),
(4,'David','david@gmail.com','Pune'),
(5,'Eva','eva@gmail.com','Chennai');


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount INT
);

INSERT INTO Orders VALUES
(101,1,'2025-04-01',5000),
(102,2,'2025-04-02',3000),
(103,3,'2025-04-03',7000),
(104,1,'2025-04-04',2000),
(105,4,'2025-04-05',9000);


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price INT,
    Stock INT
);

INSERT INTO Products VALUES
(1,'Laptop',50000,10),
(2,'Mobile',20000,20),
(3,'Tablet',15000,15),
(4,'Headphones',2000,30),
(5,'Keyboard',1000,50);


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal INT
);

INSERT INTO OrderDetails VALUES
(1,101,1,1,50000),
(2,102,2,1,20000),
(3,103,3,2,30000),
(4,104,4,2,4000),
(5,105,5,3,3000);




SELECT * FROM Customers;


SELECT * FROM Customers WHERE Name = 'Alice';


UPDATE Customers
SET Address = 'Surat'
WHERE CustomerID = 1;


DELETE FROM Customers
WHERE CustomerID = 5;



SELECT * FROM Orders;


SELECT * FROM Orders WHERE CustomerID = 1;


SELECT 
MAX(TotalAmount) AS Highest,
MIN(TotalAmount) AS Lowest,
AVG(TotalAmount) AS Average
FROM Orders;



SELECT * FROM Products ORDER BY Price DESC;


SELECT * FROM Products WHERE Price BETWEEN 1000 AND 20000;



SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;


SELECT ProductID, SUM(Quantity) AS TotalQty
FROM OrderDetails
GROUP BY ProductID;




SELECT Customers.Name, Orders.OrderID, Orders.TotalAmount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.Name, Orders.OrderID
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.Name, Orders.OrderID
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;