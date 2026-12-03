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
SET Registration_Date = '2025-01-10'
WHERE Customer_ID = 101;
SELECT * FROM Customer_SCD0;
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
CREATE TABLE Customer_SCD2 (
    Customer_SK INT PRIMARY KEY,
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
SELECT *
FROM Customer_SCD2
WHERE Is_Current = 'Y';
SELECT
    Customer_ID,
    Customer_Name,
    City,
    Start_Date,
    End_Date
FROM Customer_SCD2
WHERE Customer_ID = 101;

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
