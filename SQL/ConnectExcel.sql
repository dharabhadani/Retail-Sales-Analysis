CREATE DATABASE RetailSalesDB;
GO

USE RetailSalesDB;
GO

SELECT * FROM RetailSales

ALTER TABLE dbo.RetailSales
ALTER COLUMN ProductCategory NVARCHAR(50)

ALTER TABLE dbo.RetailSales
ALTER COLUMN CustomerID NVARCHAR(20);

ALTER TABLE dbo.RetailSales
ALTER COLUMN Gender NVARCHAR(10);
GO

--TO VERIFY THE TEXT COLUMN TYPES
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
ORDER BY ORDINAL_POSITION;

-- VERIFY THE IMPORT RECORDS OF 1000 ROWS
SELECT COUNT(*) AS TotalRecords
FROM dbo.RetailSales;

--VERIFY THE REVENUE
SELECT
    SUM(TotalAmount) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity
FROM dbo.RetailSales;

--REVENUE BY PRODUCT CATEGORY
SELECT
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM RetailSales
GROUP BY ProductCategory
ORDER BY TotalRevenue DESC;

--AVERAGE TRANSACTION VALUE
SELECT
    AVG(TotalAmount) AS AverageTransactionValue
FROM RetailSales;

--REVENUE BY GENDER
SELECT
    Gender,
    SUM(TotalAmount) AS TotalRevenue,
    COUNT(*) AS TotalTransactions
FROM RetailSales
GROUP BY Gender;