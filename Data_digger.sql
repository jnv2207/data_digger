

USE Data_Digger_New;

CREATE TABLE IF NOT EXISTS  Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

DESC Customers;

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

DESC Orders;

CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

DESC Products;

CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

DESC OrderDetails;

USE Data_Digger_New;

INSERT INTO Customers
(CustomerID, Name, Email, Address)
VALUES
(1, 'Alice', 'alice@gmail.com', 'Surat'),
(2, 'Rahul', 'rahul@gmail.com', 'Ahmedabad'),
(3, 'Priya', 'priya@gmail.com', 'Vadodara'),
(4, 'Aarav', 'aarav@gmail.com', 'Rajkot'),
(5, 'Neha', 'neha@gmail.com', 'Mumbai');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Surat'
WHERE CustomerID = 2;

SELECT * FROM Customers
WHERE CustomerID = 2;

DELETE FROM Customers
WHERE CustomerID = 5;
SELECT * FROM Customers;

SELECT * FROM Customers
WHERE Name = 'Alice';







INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-12-01', 2500.00),
(102, 2, '2026-12-03', 1500.00),
(103, 3, '2026-12-05', 3200.00),
(104, 4, '2026-12-08', 800.00),
(105, 1, '2026-12-10', 4500.00);

SELECT * FROM Orders;

SELECT * FROM Orders
WHERE CustomerID = 1;


SELECT * FROM Orders
WHERE TotalAmount > 2000;


SELECT * FROM Orders
ORDER BY OrderDate DESC;

SELECT COUNT(*) AS TotalOrders
FROM Orders;

SELECT MAX(TotalAmount) AS HighestAmount
FROM Orders;

SELECT MIN(TotalAmount) AS LowestAmount
FROM Orders;

SELECT AVG(TotalAmount) AS AverageAmount
FROM Orders;

SELECT SUM(TotalAmount) AS TotalSales
FROM Orders;






INSERT INTO Products
(ProductID, ProductName, Price, Stock)
VALUES
(201, 'Laptop', 45000.00, 10),
(202, 'Mobile', 20000.00, 15),
(203, 'Keyboard', 1200.00, 30),
(204, 'Mouse', 600.00, 25),
(205, 'Headphones', 2500.00, 20);

SELECT * FROM Products;

SELECT * FROM Products
WHERE Price > 1000;

SELECT * FROM Products
ORDER BY Price DESC;

SELECT MAX(Price) AS HighestPrice
FROM Products;

SELECT MIN(Price) AS LowestPrice
FROM Products;







INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 201, 1, 45000.00),
(2, 102, 202, 1, 20000.00),
(3, 103, 203, 2, 2400.00),
(4, 104, 204, 1, 600.00),
(5, 105, 205, 2, 5000.00);

SELECT * FROM OrderDetails;

SELECT 
    OrderDetails.OrderDetailID,
    Orders.OrderID,
    Products.ProductName,
    OrderDetails.Quantity,
    OrderDetails.SubTotal
FROM OrderDetails
JOIN Orders
ON OrderDetails.OrderID = Orders.OrderID
JOIN Products
ON OrderDetails.ProductID = Products.ProductID;


SELECT
    COUNT(*) AS Total_Orders,
    SUM(TotalAmount) AS Total_Sales,
    AVG(TotalAmount) AS Average_Order_Amount,
    MAX(TotalAmount) AS Highest_Order,
    MIN(TotalAmount) AS Lowest_Order
FROM Orders;

SELECT
    CustomerID,
    COUNT(OrderID) AS Total_Orders,
    SUM(TotalAmount) AS Total_Spending
FROM Orders
GROUP BY CustomerID;

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount
FROM Orders
ORDER BY TotalAmount DESC;

SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount
FROM Orders
WHERE TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders
);

SELECT DISTINCT CustomerID
FROM Orders;

SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount
FROM Orders
ORDER BY TotalAmount DESC
LIMIT 3;

SELECT
    Products.ProductID,
    Products.ProductName,
    SUM(OrderDetails.Quantity) AS TotalQuantity
FROM Products
JOIN OrderDetails
ON Products.ProductID = OrderDetails.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY TotalQuantity DESC
LIMIT 3;


SELECT
    ProductID,
    COUNT(*) AS Total_Records
FROM OrderDetails
WHERE ProductID = 201
GROUP BY ProductID;

SELECT COUNT(*) AS TimesProductAppearedInOrders
FROM OrderDetails
WHERE ProductID = 1;

DELETE FROM Customers
WHERE CustomerID = 5;



SELECT * FROM Customers;

SELECT * FROM Orders;

SELECT * FROM Products;

SELECT * FROM OrderDetails;


