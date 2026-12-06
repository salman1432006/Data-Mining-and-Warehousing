CREATE TABLE Customer_SCD0 (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Registration_Date DATE,
    City VARCHAR(50)
);
INSERT INTO Customer_SCD0 VALUES
(101, 'Rahul Sharma', '2024-01-10', 'Hyderabad'),
(102, 'Priya Reddy', '2024-02-15', 'Vijayawada');
UPDATE Customer_SCD0
SET City = 'Bangalore'
WHERE Customer_ID = 101;
SELECT * FROM Customer_SCD0;
CREATE TABLE Product_SCD0 (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Launch_Date DATE,
    Product_Price DECIMAL(10,2)
);

INSERT INTO Product_SCD0 VALUES
(201, 'Laptop', '2024-03-01', 50000),
(202, 'Mobile', '2024-04-15', 25000);
UPDATE Product_SCD0
SET Product_Price = 55000
WHERE Product_ID = 201;
SELECT * FROM Product_SCD0;
CREATE TABLE Customer_SCD1 (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50)
);
INSERT INTO Customer_SCD1 VALUES
(101, 'Rahul Sharma', 'Hyderabad', 'Telangana'),
(102, 'Priya Reddy', 'Vijayawada', 'Andhra Pradesh');
UPDATE Customer_SCD1
SET City = 'Bangalore',
    State = 'Karnataka'
WHERE Customer_ID = 101;
SELECT * FROM Customer_SCD1;
CREATE TABLE Product_SCD1 (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Product_Price DECIMAL(10,2)
);
INSERT INTO Product_SCD1 VALUES
(201, 'Laptop', 'Electronics', 50000),
(202, 'Mobile', 'Electronics', 25000);
UPDATE Product_SCD1
SET Product_Price = 55000
WHERE Product_ID = 201;
SELECT * FROM Product_SCD1;
CREATE TABLE Customer_SCD2 (
    Customer_SK INT  PRIMARY KEY,
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Start_Date DATE,
    End_Date DATE,
    Is_Current CHAR(1)
);
INSERT INTO Customer_SCD2
(Customer_ID, Customer_Name, City,
 Start_Date, End_Date, Is_Current)
VALUES
(101, 'Rahul Sharma', 'Hyderabad',
 '2024-01-01', '9999-12-31', 'Y'),

(102, 'Priya Reddy', 'Vijayawada',
 '2024-02-01', '9999-12-31', 'Y');
UPDATE Customer_SCD2
SET End_Date = '2025-06-30',
    Is_Current = 'N'
WHERE Customer_ID = 101
AND Is_Current = 'Y';
INSERT INTO Customer_SCD2
(Customer_ID, Customer_Name, City,
 Start_Date, End_Date, Is_Current)
VALUES
(101, 'Rahul Sharma', 'Bangalore',
 '2025-07-01', '9999-12-31', 'Y');
SELECT
    Customer_SK,
    Customer_ID,
    Customer_Name,
    City,
    Start_Date,
    End_Date,
    Is_Current
FROM Customer_SCD2
WHERE Customer_ID = 101
ORDER BY Start_Date;
CREATE TABLE Product_SCD2 (
    Product_SK INT PRIMARY KEY,
    Product_ID INT,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Product_Price DECIMAL(10,2),
    Start_Date DATE,
    End_Date DATE,
    Is_Current CHAR(1)
);
INSERT INTO Product_SCD2
(Product_ID, Product_Name, Category, Product_Price,
 Start_Date, End_Date, Is_Current)
VALUES
(201, 'Laptop', 'Electronics', 50000,
 '2024-01-01', '9999-12-31', 'Y'),

(202, 'Mobile', 'Electronics', 25000,
 '2024-01-01', '9999-12-31', 'Y');
UPDATE Product_SCD2
SET End_Date = '2025-03-31',
    Is_Current = 'N'
WHERE Product_ID = 201
AND Is_Current = 'Y';
INSERT INTO Product_SCD2
(Product_ID, Product_Name, Category, Product_Price,
 Start_Date, End_Date, Is_Current)
VALUES
(201, 'Laptop', 'Electronics', 55000,
 '2025-04-01', '9999-12-31', 'Y');

SELECT
    Product_SK,
    Product_ID,
    Product_Name,
    Category,
    Product_Price,
    Start_Date,
    End_Date,
    Is_Current
FROM Product_SCD2
WHERE Product_ID = 201
ORDER BY Start_Date;
CREATE TABLE Customer_SCD3 (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Current_City VARCHAR(50),
    Previous_City VARCHAR(50)
);
INSERT INTO Customer_SCD3 VALUES
(101, 'Rahul Sharma', 'Hyderabad', NULL),
(102, 'Priya Reddy', 'Vijayawada', NULL);
UPDATE Customer_SCD3
SET Previous_City = Current_City,
    Current_City = 'Bangalore'
WHERE Customer_ID = 101;
SELECT * FROM Customer_SCD3;
CREATE TABLE Product_SCD3 (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Current_Price DECIMAL(10,2),
    Previous_Price DECIMAL(10,2)
);
INSERT INTO Product_SCD3 VALUES
(201, 'Laptop', 50000, NULL),
(202, 'Mobile', 25000, NULL);
UPDATE Product_SCD3
SET Previous_Price = Current_Price,
    Current_Price = 55000
WHERE Product_ID = 201;
SELECT * FROM Product_SCD3;


