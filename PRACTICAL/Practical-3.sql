CREATE TABLE Dim_Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Brand VARCHAR(50),
    Unit_Price DECIMAL(10,2)
);
CREATE TABLE Dim_Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    City VARCHAR(50),
    State VARCHAR(50)
);
CREATE TABLE Dim_Store (
    Store_ID INT PRIMARY KEY,
    Store_Name VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50)
);
CREATE TABLE Dim_Date (
    Date_ID INT PRIMARY KEY,
    Full_Date DATE,
    Day INT,
    Month INT,
    Quarter INT,
    Year INT
);
CREATE TABLE Fact_Sales (
    Sales_ID INT PRIMARY KEY,
    Product_ID INT,
    Customer_ID INT,
    Store_ID INT,
    Date_ID INT,
    Quantity INT,
    Sales_Amount DECIMAL(12,2),
    Profit DECIMAL(12,2),

    FOREIGN KEY (Product_ID)
        REFERENCES Dim_Product(Product_ID),

    FOREIGN KEY (Customer_ID)
        REFERENCES Dim_Customer(Customer_ID),

    FOREIGN KEY (Store_ID)
        REFERENCES Dim_Store(Store_ID),

    FOREIGN KEY (Date_ID)
        REFERENCES Dim_Date(Date_ID)
);
INSERT INTO Dim_Product VALUES
(101, 'Laptop', 'Electronics', 'Dell', 55000),
(102, 'Mobile', 'Electronics', 'Samsung', 25000),
(103, 'Chair', 'Furniture', 'Nilkamal', 5000);
INSERT INTO Dim_Customer VALUES
(201, 'Rahul Sharma', 'Male', 'Hyderabad', 'Telangana'),
(202, 'Priya Reddy', 'Female', 'Vijayawada', 'Andhra Pradesh'),
(203, 'Amit Kumar', 'Male', 'Chennai', 'Tamil Nadu');
INSERT INTO Dim_Store VALUES
(301, 'Store A', 'Hyderabad', 'Telangana'),
(302, 'Store B', 'Vijayawada', 'Andhra Pradesh');
INSERT INTO Dim_Date VALUES
(20260101, '2026-01-01', 1, 1, 1, 2026),
(20260102, '2026-01-02', 2, 1, 1, 2026),
(20260103, '2026-01-03', 3, 1, 1, 2026);
INSERT INTO Fact_Sales VALUES
(1, 101, 201, 301, 20260101, 2, 110000, 10000),
(2, 102, 202, 302, 20260102, 3, 75000, 9000),
(3, 103, 203, 301, 20260103, 4, 20000, 4000);
SELECT
    f.Sales_ID,
    p.Product_Name,
    c.Customer_Name,
    s.Store_Name,
    d.Full_Date,
    f.Quantity,
    f.Sales_Amount,
    f.Profit
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID
JOIN Dim_Customer c
    ON f.Customer_ID = c.Customer_ID
JOIN Dim_Store s
    ON f.Store_ID = s.Store_ID
JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID;
SELECT
    p.Product_Name,
    SUM(f.Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID
GROUP BY p.Product_Name;
SELECT
    s.Store_Name,
    SUM(f.Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.Store_ID = s.Store_ID
GROUP BY s.Store_Name;
SELECT
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Fact_Sales;
CREATE TABLE Dim_Category (
    Category_ID INT PRIMARY KEY,
    Category_Name VARCHAR(50)
);
CREATE TABLE Dim_Product_Snowflake (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category_ID INT,
    Brand VARCHAR(50),
    Unit_Price DECIMAL(10,2),

    FOREIGN KEY (Category_ID)
        REFERENCES Dim_Category(Category_ID)
);
CREATE TABLE Dim_Geography (
    Geography_ID INT PRIMARY KEY,
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50)
);
CREATE TABLE Dim_Customer_Snowflake (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Geography_ID INT,

    FOREIGN KEY (Geography_ID)
        REFERENCES Dim_Geography(Geography_ID)
);
INSERT INTO Dim_Category VALUES
(1, 'Electronics'),
(2, 'Furniture');
INSERT INTO Dim_Product_Snowflake VALUES
(101, 'Laptop', 1, 'Dell', 55000),
(102, 'Mobile', 1, 'Samsung', 25000),
(103, 'Chair', 2, 'Nilkamal', 5000);
INSERT INTO Dim_Geography VALUES
(1, 'Hyderabad', 'Telangana', 'India'),
(2, 'Vijayawada', 'Andhra Pradesh', 'India'),
(3, 'Chennai', 'Tamil Nadu', 'India');
INSERT INTO Dim_Customer_Snowflake VALUES
(201, 'Rahul Sharma', 'Male', 1),
(202, 'Priya Reddy', 'Female', 2),
(203, 'Amit Kumar', 'Male', 3);
SELECT
    cat.Category_Name,
    SUM(f.Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Product_Snowflake p
    ON f.Product_ID = p.Product_ID
JOIN Dim_Category cat
    ON p.Category_ID = cat.Category_ID
GROUP BY cat.Category_Name;
SELECT
    g.State,
    c.Customer_Name,
    SUM(f.Sales_Amount) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Customer_Snowflake c
    ON f.Customer_ID = c.Customer_ID
JOIN Dim_Geography g
    ON c.Geography_ID = g.Geography_ID
GROUP BY g.State, c.Customer_Name;
SELECT
    p.Product_Name,
    cat.Category_Name,
    c.Customer_Name,
    g.City,
    g.State,
    f.Sales_Amount
FROM Fact_Sales f
JOIN Dim_Product_Snowflake p
    ON f.Product_ID = p.Product_ID
JOIN Dim_Category cat
    ON p.Category_ID = cat.Category_ID
JOIN Dim_Customer_Snowflake c
    ON f.Customer_ID = c.Customer_ID
JOIN Dim_Geography g
    ON c.Geography_ID = g.Geography_ID;
