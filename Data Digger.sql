/* ==========================================================================
   E-COMMERCE DATABASE
   Tables: Customers, Orders, Products, OrderDetails
   ========================================================================== */


/* --------------------------------------------------------------------------
   TABLE 1: CUSTOMERS
   -------------------------------------------------------------------------- */

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name       VARCHAR(50),
    Email      VARCHAR(50),
    Address    VARCHAR(50)
);

INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES
    (1,  'Rahul',  'rahul@gmail.com',  'Mumbai'),
    (2,  'Priya',  'priya@gmail.com',  'Surat'),
    (3,  'Alice',   'Alice@gmail.com',   'Delhi'),
    (4,  'Neha',   'neha@gmail.com',   'Ahmedabad'),
    (5,  'Rohit',  'rohit@gmail.com',  'Jaipur'),
    (6,  'Anjali', 'anjali@gmail.com', 'Pune'),
    (7,  'Vikas',  'vikas@gmail.com',  'Lucknow'),
    (8,  'Alice',  'Alice1@gmail.com',  'Vadodara'),
    (9,  'Karan',  'karan@gmail.com',  'Indore'),
    (10, 'Sneha',  'sneha@gmail.com',  'Rajkot');

-- Update: change Rahul's address
UPDATE Customers
SET    Address = 'Ujjain'
WHERE  Name = 'Rahul';

-- Delete: remove customer with ID 6
DELETE FROM Customers
WHERE  CustomerID = 6;

-- Select: find customer by name
SELECT *
FROM   Customers
WHERE  Name = 'Alice';


/* --------------------------------------------------------------------------
   TABLE 2: ORDERS
   -------------------------------------------------------------------------- */

CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY,
    CustomerID  INT,
    OrderDate   DATE,
    TotalAmount INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
    (101, 1, '2026-11-15', 2500),
    (102, 2, '2026-11-20', 4500),
    (103, 3, '2026-11-25', 1200),
    (104, 4, '2026-11-28', 7800),
    (105, 5, '2026-12-01', 3200),
    (106, 1, '2026-12-03', 1500),
    (107, 3, '2026-12-05', 9500),
    (108, 7, '2026-12-07',  600),
    (109, 8, '2026-12-08', 5500),
    (110, 9, '2026-12-09', 2000);

-- Select: all orders of customer 1
SELECT *
FROM   Orders
WHERE  CustomerID = 1;

-- Update: change total amount of order 106
UPDATE Orders
SET    TotalAmount = 5500
WHERE  OrderID = 106;

-- Delete: remove order 109
DELETE FROM Orders
WHERE  OrderID = 109;

-- Select: orders placed in the last 30 days
SELECT *
FROM   Orders
WHERE  OrderDate >= CURRENT_DATE - INTERVAL 30 DAY;

-- Aggregate: highest, lowest and average order amount
SELECT
    MAX(TotalAmount) AS highest_amount,
    MIN(TotalAmount) AS lowest_amount,
    AVG(TotalAmount) AS average_amount
FROM Orders;


/* --------------------------------------------------------------------------
   TABLE 3: PRODUCTS
   -------------------------------------------------------------------------- */

CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price       DECIMAL(10, 2),
    Stock       INT
);

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
    (1,  'Laptop',     55000, 10),
    (2,  'Mouse',        500, 50),
    (3,  'Keyboard',    1200, 25),
    (4,  'Monitor',    15000,  8),
    (5,  'Headphones',  1800, 30),
    (6,  'USB Cable',    250,  0),
    (7,  'Smartphone', 18000, 15),
    (8,  'Webcam',      2000, 12),
    (9,  'Pendrive',     700,  0),
    (10, 'Speaker',     3500, 20);

-- Select: all products, most expensive first
SELECT *
FROM   Products
ORDER BY Price DESC;

-- Update: change speaker price
UPDATE Products
SET    Price = 2350
WHERE  ProductID = 10;

-- Delete: remove out-of-stock products
DELETE FROM Products
WHERE  Stock = 0;

-- Select: products priced between 500 and 2000
SELECT *
FROM   Products
WHERE  Price BETWEEN 500 AND 2000;

-- Aggregate: highest and lowest price
SELECT ProductName,price 
FROM products
WHERE price = (SELECT MAX(price) FROM products);

SELECT ProductName,price 
FROM products
WHERE price = (SELECT MIN(price) FROM products);



/* --------------------------------------------------------------------------
   TABLE 4: ORDERDETAILS
   -------------------------------------------------------------------------- */

CREATE TABLE OrderDetails (
    OrderDetailID INT            PRIMARY KEY,
    OrderID       INT            NOT NULL,
    ProductID     INT            NOT NULL,
    Quantity      INT            NOT NULL,
    SubTotal      DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID)   REFERENCES Orders (OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products (ProductID)
);

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
    (1, 101, 1, 2, 1000.00),
    (2, 101, 3, 1,  450.00),
    (3, 102, 2, 4, 2000.00),
    (4, 103, 1, 1,  500.00),
    (5, 104, 3, 3, 1350.00),
    (6, 105, 2, 2, 1000.00);

-- Select: details of order 101
SELECT *
FROM   OrderDetails
WHERE  OrderID = 101;

-- Aggregate: total revenue
SELECT SUM(Quantity * SubTotal) AS TotalRevenue
FROM   OrderDetails;

-- Top 3 best-selling products by quantity
SELECT   ProductID,
         SUM(Quantity) AS TotalQuantity
FROM     OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

-- Count: how many times product 1 was sold
SELECT COUNT(*) AS TimesSold
FROM   OrderDetails
WHERE  ProductID = 1;
