CREATE DATABASE MARKET
USE MARKET
CREATE TABLE products
(
Id INT PRIMARY KEY  IDENTITY(1,1),
[Name] VARCHAR(100),
Price DECIMAL(10, 2)
);
ALTER TABLE Products
ADD Brand VARCHAR(100);

INSERT INTO products ([Name],Price,Brand) VALUES
('Apple iPhone 13', 999.99, 'Apple'),
('Samsung Galaxy S21', 849.99, 'Samsung'),
('Xiaomi Redmi Note 10', 199.99, 'Xiaomi'),
('OnePlus 9', 729.99, 'OnePlus'),
('Sony Xperia 5', 799.99, 'Sony'),
('Nokia 3310', 49.99, 'Nokia'),
('Huawei P40', 649.99, 'Huawei'),
('Motorola G50', 249.99, 'Motorola'),
('Asus Zenfone 8', 599.99, 'Asus'),
('Realme GT', 429.99, 'Realme'),
('Google Pixel 6', 599.99, 'Google'),
('Lenovo Legion', 999.99, 'Lenovo'),
('Honor 50', 449.99, 'Honor'),
('BlackBerry Classic', 299.99, 'BlackBerry'),
('HTC Desire', 199.99, 'HTC');
SELECT * FROM products
 UPDATE Products
SET Price = 699.99
WHERE Name = 'OnePlus 9';
DELETE FROM Products
WHERE Name = 'Huawei P40';
SELECT * FROM Products
WHERE Price < (SELECT AVG(Price) FROM Products);
SELECT * FROM Products
WHERE Price > 10;
SELECT CONCAT(Name, ' - ', Brand) AS ProductInfo
FROM Products
WHERE LEN(Brand) > 5;


CREATE TABLE Employee (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Fullname NVARCHAR(255) NOT NULL,
    Age INT NOT NULL CHECK (Age >= 0),
    Email NVARCHAR(255) NOT NULL UNIQUE,
    Salary DECIMAL(10,0) NOT NULL CHECK (Salary BETWEEN 300 AND 2000)
);
INSERT INTO Employee (Fullname, Age, Email, Salary) VALUES
('Eldar Mammadov', 30, 'eldar@mail.com', 1500),
('Leyla Aliyeva', 25, 'leyla@mail.com', 1200),
('Kamran Huseynov', 40, 'kamran@mail.com', 1800);
SELECT * FROM Employee;
SELECT Fullname, Age FROM Employee WHERE Age > 30;
UPDATE Employee
SET Salary = 1600
WHERE Fullname = 'Eldar Mammadov';
DELETE FROM Employee
WHERE Fullname = 'Kamran Huseynov';




