----------------------------------------------first table ----------------------------------------------

create TABLE Customers(
    customerID int PRIMARY key,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Address VARCHAR(50)
    );

INSERT INTO Customers (customerID, Name, Email, Address)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 'Mumbai'),
(2, 'Priya', 'priya@gmail.com', 'Surat'),
(3, 'Amit', 'amit@gmail.com', 'Delhi'),
(4, 'Neha', 'neha@gmail.com', 'Ahmedabad'),
(5, 'Rohit', 'rohit@gmail.com', 'Jaipur'),
(6, 'Anjali', 'anjali@gmail.com', 'Pune'),
(7, 'Vikas', 'vikas@gmail.com', 'Lucknow'),
(8, 'Pooja', 'pooja@gmail.com', 'Vadodara'),
(9, 'Karan', 'karan@gmail.com', 'Indore'),
(10, 'Sneha', 'sneha@gmail.com', 'Rajkot');

update customers set address='uijjain' where name='Rahul';

delete from customers where customerID=6;

select * from customers where name="Alice";



--------------------------------------second table -----------------------------------------------

create table Orders(
    OrderID int PRIMARY key,
    customerID int,
    OrderDate DATE,
    TotalAmount int,
    FOREIGN KEY (customerID) REFERENCES Customers(customerID)
);

INSERT INTO Orders (OrderID, customerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-11-15', 2500.00),
(102, 2, '2026-11-20', 4500.00),
(103, 3, '2026-11-25', 1200.00),
(104, 4, '2026-11-28', 7800.00),
(105, 5, '2026-12-01', 3200.00),
(106, 1, '2026-12-03', 1500.00),
(107, 3, '2026-12-05', 9500.00),
(108, 7, '2026-12-07', 600.00),
(109, 8, '2026-12-08', 5500.00),
(110, 9, '2026-12-09', 2000.00);


select * from orders where customerID=1;

update orders set TotalAmount=5500 where orderid=106;

delete from orders where orderID=109;

SELECT *
FROM Orders
WHERE OrderDate >= CURRENT_DATE - INTERVAL 30 DAY;

select 
 MAX(TotalAmount) AS highet_amount,
 MIN(TotalAmount) AS lowest_amount,
 AVG(TotalAmount) AS average_amount
 from orders;

----------------------------------------------third table -------------------------------------------------

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Laptop', 55000, 10),
(2, 'Mouse', 500, 50),
(3, 'Keyboard', 1200, 25),
(4, 'Monitor', 15000, 8),
(5, 'Headphones', 1800, 30),
(6, 'USB Cable', 250, 0),
(7, 'Smartphone', 18000, 15),
(8, 'Webcam', 2000, 12),
(9, 'Pendrive', 700, 0),
(10, 'Speaker', 3500, 20);

select * from products ORDER BY price desc ;

UPDATE Products
SET Price = 2350
WHERE ProductID = 10;

DELETE FROM Products
WHERE Stock = 0;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT
    MAX(Price) AS Highest_Price,
    MIN(Price) AS Lowest_Price
FROM Products;


---------------------------------------------------four table ------------------------------------------------------------------

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT NOT NULL,
    SubTotal      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 101, 1, 2, 1000.00),
(2, 101, 3, 1,  450.00),
(3, 102, 2, 4, 2000.00),
(4, 103, 1, 1,  500.00),
(5, 104, 3, 3, 1350.00),
(6, 105, 2, 2, 1000.00);

SELECT * FROM OrderDetails
WHERE OrderID = 101;

select sum(quantity*subtotal) as totalrevenue from orderdetails;


select ProductID,sum(quantity) as totalquantity from orderdetails
group by ProductID order by totalquantity desc limit 3;


SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1;
