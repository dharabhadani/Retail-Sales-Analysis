--VIEW ALL COLUMN DATA
SELECT *
FROM dbo.RetailSales;


-- VIEW SPECIFIC COLUMNS
SELECT
    TransactionID,
    ProductCategory,
    TotalAmount
FROM dbo.RetailSales;

--FIND UNIQUE VALUE USING DISTICT
SELECT DISTINCT ProductCategory
FROM dbo.RetailSales;

SELECT DISTINCT Gender
FROM dbo.RetailSales;

--COUNT UNIQUE CATEGORIES
SELECT COUNT(DISTINCT ProductCategory) AS TotalCategories --unique productcategory
FROM dbo.RetailSales;

SELECT COUNT( DISTINCT CustomerID) AS TotalCustomerID --unique customerid
FROM dbo.RetailSales;



--WHERE CLAUSE
-- FIND TRANSACTIONS WHERE SALES ARE GRATER THAN 500
SELECT * 
FROM dbo.RetailSales
WHERE TotalAmount > 500;

-- FIND ONLY ELECTRONICS TRANSACTION
SELECT *
FROM dbo.RetailSales
WHERE ProductCategory = 'Electronics'

-- FIND CUSTOMERS AGED ABOVE 40
SELECT *
FROM dbo.RetailSales
WHERE Age > 40;


-- COMBINE CONDITIONS USING AND
-- FIND FEMALE CUSTOMERS WHOSE SALES ARE GREATER THAN 500
SELECT *
FROM dbo.RetailSales
WHERE Gender = 'Female'
AND TotalAmount > 500;

-- FIND CUSTOMERS WHO BAUGHT ELECTRONICS OR BEAUTY PRODUCT
SELECT *
FROM dbo.RetailSales
WHERE ProductCategory = 'Electronics'
OR ProductCategory = 'Beauty';

-- FIND TRANSACTIONS WHERE PRODUCT CATEGORY IS CLOTHING AND QUANTITY IS GREATER THAN 2
SELECT * 
FROM dbo.RetailSales
WHERE ProductCategory = 'Clothing' AND Quantity > 2

-- FIND TRANSACTION WHERE AGE IS IN BETWEEN 25 AND 40
SELECT * 
FROM dbo.RetailSales
WHERE AGE BETWEEN 25 AND 40

-- FIND TRANSACTIONS WHERE PRODUCT CATEGORY IS EITHER ELECTRONICS OR BEAUTY USING IN
SELECT * 
FROM dbo.RetailSales
WHERE ProductCategory IN ('Electronics', 'Beauty');


-- ORDER BY and TOP
-- SORT SALES FROM HIGHEST TO LOWEST
-- DESC HIGHEST TO LOWEST 
-- ASC LOWEST TO HIGHEST
SELECT *
FROM dbo.RetailSales
ORDER BY TotalAmount DESC;

-- TOP 5 HIGHEST TRANSACTIONS
SELECT TOP 5 *
FROM dbo.RetailSales
ORDER BY TotalAmount DESC;

-- FIND THE 10 OLDEST CUSTOMERS BY AGE
SELECT TOP 10 *
FROM dbo.RetailSales
ORDER BY Age DESC;

SELECT *
FROM dbo.RetailSales
ORDER BY TransactionDate ASC;

-- FIND TOP 5 TRANSACTIONS IN THE ELCECTRONICS BY TOTAL AMOUNT, HIGHEST FIRST
SELECT TOP 5 *
FROM dbo.RetailSales
WHERE ProductCategory = 'Electronics'
ORDER BY TotalAmount Desc;

-- AGGREGATION FUNCTIONS
-- COUNT RECORDS
SELECT COUNT(*) AS TotalTransactions
FROM dbo.RetailSales;

-- SUM - CALCULATE TOTAL REVENUE
SELECT SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales;

-- AVG CALCULATE AVERAGE SALE
SELECT AVG(TotalAmount) AS AverageTransactionValue
FROM dbo.RetailSales;

-- MAX - FIND THE HIGHEST SALE
SELECT MAX(TotalAmount) AS HighestSale
FROM dbo.RetailSales;

-- MIN - THE LOWEST SALE
SELECT MIN(TotalAmount) AS LowestSale
FROM dbo.RetailSales;

-- GROUP BY
-- TOTAL REVENUE BY PRODUCT CATEGORY
SELECT
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY ProductCategory;

-- NO. OF TRANSACTION BY CATEGORY
SELECT
    ProductCategory,
    COUNT(*) AS TotalTransactions
FROM dbo.RetailSales
GROUP BY ProductCategory;

-- AVG SALES BY CATEGORY
SELECT
    ProductCategory,
    AVG(TotalAmount) AS AverageSales
FROM dbo.RetailSales
GROUP BY ProductCategory;

-- SORT CATEGORIES BY HIGHEST REVENUE
SELECT
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY ProductCategory
ORDER BY TotalRevenue DESC;

-- TOTAL REVENUE FOR EACH GENDER
SELECT 
    Gender,
    SUM(totalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY Gender;

-- TOTAL QUANTITY SOLD FOR EACH PRODUCT
SELECT 
    ProductCategory,
    SUM(Quantity) AS TotalQuantity    
FROM dbo.RetailSales
GROUP BY ProductCategory;

-- TOTAL NO. OF TRANSACTION FOR EACH PRODUCT CATEGORY
SELECT 
    ProductCategory,
    COUNT(*) AS TotalTransactions
FROM dbo.RetailSales
GROUP BY ProductCategory;

-- AVG TOTAL AMOUNT FOR EACH GENDER
SELECT 
    Gender,
    AVG(TotalAmount) AS AvgTotalAmount
FROM dbo.RetailSales
GROUP BY Gender;

-- PRODUCT CATEGORY AND TOTAL REVENUE, SORTED FROM HIGHEST TO LOWEST
SELECT 
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY ProductCategory
ORDER BY TotalRevenue DESC;
    
-- WHERE AND HAVING
-- WHERE FILTERS INDIVIDUAL ROWS BEFORE GROUPING
-- HAVING FILTRS GROUPS AFTER AGGREGATION

-- FIND TRANSACTIONS WHERE SALES AMOUNT IS GREATER THAN 500 AND THEN CALCULATE REVENUE BY CATEGORY
SELECT
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
WHERE TotalAmount > 500
GROUP BY ProductCategory;

-- FIND PRODUCT CATEGORY WHOSE TOTAL REVENUE IS GREATER THAN 1,00,000
SELECT
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY ProductCategory
HAVING SUM(TotalAmount) > 100000;

-- FIND ELECTRONICS AND CLOTHING CATEGORIES WHERE TOTAL REVENUE EXCEEDS 100,000 , CONSIDERING ONLY TRANSACTIONS OVER 500
SELECT 
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
WHERE TotalAmount > 500
  AND ProductCategory IN ('Electronics', 'Clothing')
GROUP BY ProductCategory
HAVING SUM(TotalAmount) > 100000;

-- FIND PRODUCT CATEGORY WITH TOTAL REVENUE GREATER THAN 100,000
SELECT 
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
GROUP BY ProductCategory
HAVING SUM(TotalAmount) > 100000;

-- FIND GENDERS WHERE AVG TRANSACTION AMOUNT IS GREATER THAN 450
SELECT 
    Gender,
    AVG(TotalAmount) AS AVGTransaction
FROM dbo.RetailSales
GROUP BY Gender
HAVING AVG(TotalAmount) > 450

-- CALCULATE TOTAL REVENUE BY PRODUCTCATEGORY, CONSIDERING ONLY TRANSACTIONS WHERE TOTALAMOUNT IS GREATER THAN 500
SELECT 
    ProductCategory,
    SUM(TotalAmount) AS TotalRevenue
FROM dbo.RetailSales
WHERE TotalAmount> 500
GROUP BY ProductCategory;

--FIND PRODUCT CATEGORY WITH MORE THAN 300 TRANSECTION
SELECT 
    ProductCategory,
    SUM(Quantity) AS TotalTransection
FROM dbo.RetailSales
GROUP BY ProductCategory
HAVING SUM(Quantity) > 300

-- FIND CATEGORIES WHERE TOTAL QUANTITY SOLD IS GREATER THAN 800
SELECT 
    ProductCategory,
    SUM(Quantity) AS TotalTransection
FROM dbo.RetailSales
GROUP BY ProductCategory
HAVING SUM(Quantity) > 800

