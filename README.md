# Retail Sales Data Analysis | Excel & SQL Server

## Project Overview

This project focuses on analyzing retail sales data using Microsoft Excel and Microsoft SQL Server (SSMS) to identify sales trends, evaluate product category performance, and generate meaningful business insights.

The project follows a practical data analytics workflow, starting with data exploration and validation in Excel, followed by data preparation, exploratory business analysis, and SQL-based data analysis.

The goal is to transform raw retail transaction data into meaningful insights that can support business decision-making.

## Tools & Technologies

- **Microsoft Excel:** Data exploration, data cleaning, data validation, Excel Tables, formulas, and PivotTables.
- **Microsoft SQL Server:** Database creation, table management, data querying, and business analysis.
- **SQL Server Management Studio (SSMS):** SQL query execution and database management.
- **GitHub:** Project documentation and version control.

## Dataset Description

**Dataset:** `retail_sales_dataset`

The dataset contains 1,000 retail transactions with customer demographics and product sales information.

| Column | Description | Data Type |
|---|---|---|
| Transaction ID | Unique transaction identifier | Whole Number |
| Date | Date of transaction | Date |
| Customer ID | Unique customer identifier | Text |
| Gender | Customer gender | Text |
| Age | Customer age | Whole Number |
| Product Category | Category of purchased product | Text |
| Quantity | Number of units purchased | Whole Number |
| Price per Unit | Price of each unit | Whole Number |
| Total Amount | Total transaction value | Whole Number |


**Business Rule:**

`Total Amount = Quantity × Price per Unit`

## Project Workflow

### Step 1: Data Exploration

The initial dataset was examined to understand its structure, data types, completeness, and consistency.

**Initial Data Quality Assessment:**


| Validation Check | Result |
|---|---:|
| Total Records | 1,000 |
| Missing Values | 0 |
| Duplicate Rows | 0 |
| Duplicate Transaction IDs | 0 |
| Unique Customers | 1,000 |
| Unique Transactions | 1,000 |
| Incorrect Total Amount Calculations | 0 |

**Key Observations:**
- No missing values were identified.
- No duplicate records or transaction IDs were found.
- Each transaction had a valid customer ID.
- All transaction amounts matched the business calculation rule.

### Step 2: Data Cleaning & Preparation in Excel

The dataset was converted into an Excel Table using `Ctrl + T` and renamed **RetailSales_Analysis**.

**Task 1: Data Validation**
Created a temporary calculated column named `Calculated Amount`: =[@Quantity]*[@[Price per Unit]]


Created another column named `Validation` to compare the calculated amount against the existing sales amount: =IF([@[Calculated Amount]]=[@[Total Amount]],"Correct","Mismatch")

**Result:** All 1,000 records returned "Correct", confirming that the sales calculations were accurate.

**Task 2: Creating Analytical Columns**
Additional columns were created to support time-based and customer segmentation analysis.

**Month:**
=TEXT([@Date],"mmm")

**Year:**
=YEAR([@Date])

**Age Group:**
=IFS([@Age]<25,"18-24",[@Age]<35,"25-34",[@Age]<45,"35-44",[@Age]<55,"45-54",TRUE,"55+")

These columns allow analysis of monthly sales, yearly performance, and customer age-group patterns.

### Step 3: Business Analysis Using Excel PivotTables

A PivotTable was created to analyze total revenue by product category.

**Revenue by Product Category**

| Product Category | Total Revenue |
|---|---:|
| Electronics | 156,905 |
| Clothing | 155,580 |
| Beauty | 143,515 |
| **Grand Total** | **456,000** |

**Business Insights:**

- Electronics generated the highest revenue of 156,905.
- Clothing generated 155,580 in revenue, performing very close to Electronics.
- Beauty generated the lowest revenue at 143,515.
- Total revenue across all product categories was 456,000.

**Initial Business Conclusion:**

Electronics and Clothing are the leading revenue-generating categories. The business could further investigate product demand, pricing, and promotional opportunities across all three categories to improve overall sales performance.

### Step 4: SQL Server Database Development

The cleaned Excel dataset was imported into Microsoft SQL Server using SQL Server Management Studio (SSMS).

**1. Create Database**

CREATE DATABASE RetailSalesDB;
GO

USE RetailSalesDB;
GO

**2. Create Table**

CREATE TABLE RetailSales (
    TransactionID INT,
    TransactionDate DATE,
    CustomerID NVARCHAR(20),
    Gender NVARCHAR(10),
    Age INT,
    ProductCategory NVARCHAR(50),
    Quantity INT,
    PricePerUnit DECIMAL(10,2),
    TotalAmount DECIMAL(10,2)
);


**3. Import Dataset**

The Excel dataset was imported into the SQL Server table using the SSMS Import Data Wizard.

The Excel columns were mapped to their corresponding SQL Server columns.

### Step 5: SQL Data Analysis

SQL queries were developed to answer business questions and extract meaningful insights from the retail sales database.

**Key Business Questions:**

1. What is the total revenue generated?
2. How many transactions were recorded?
3. What is the revenue generated by each product category?
4. What is the average transaction value?
5. How does revenue compare across customer genders?

**SQL Concepts Practiced**

The project includes 36 SQL queries covering the following concepts:

| SQL Concept | Application |
|---|---|
| SELECT | Retrieve all or specific columns |
| DISTINCT | Identify unique values |
| COUNT() | Count records and transactions |
| WHERE | Filter records based on conditions |
| AND / OR | Apply multiple filtering conditions |
| BETWEEN | Filter customers by age range |
| IN | Filter multiple product categories |
| ORDER BY | Sort transactions and revenue |
| TOP | Retrieve highest-value transactions |
| SUM() | Calculate total revenue |
| AVG() | Calculate average transaction value |
| MAX() / MIN() | Identify highest and lowest sales |
| GROUP BY | Aggregate revenue by category and gender |
| HAVING | Filter aggregated business results |

**Detailed SQL Analysis Questions**

The SQL scripts cover:

- Viewing all columns and selected columns.
- Identifying unique product categories.
- Counting distinct categories.
- Filtering transactions with sales greater than 500.
- Analyzing Electronics, Clothing, and Beauty transactions.
- Identifying customers above 40 years of age.
- Filtering transactions by gender, age, category, and quantity.
- Retrieving the top 5 highest transactions.
- Identifying the top 10 oldest customers.
- Finding the top 5 Electronics transactions by revenue.
- Calculating total, average, maximum, and minimum sales.
- Analyzing revenue and transaction counts by product category.
- Analyzing revenue, quantity, and average sales by gender.
- Filtering categories based on revenue thresholds.
- Identifying categories with more than 300 transactions.

### Step 6: Key Business Findings

Based on the initial Excel analysis:

| Business Metric | Result |
|---|---:|
| Total Transactions | 1,000 |
| Unique Customers | 1,000 |
| Total Revenue | 456,000 |
| Highest Revenue Category | Electronics |
| Lowest Revenue Category | Beauty |

**Key Findings:**

1. The dataset contains 1,000 transactions from 1,000 unique customers.
2. Total retail revenue is 456,000.
3. Electronics is the highest revenue-generating product category.
4. Clothing is a close second in revenue contribution.
5. All 1,000 transaction amounts passed the calculation validation.

## Skills Demonstrated

- Data Exploration and Data Quality Assessment
- Data Cleaning and Validation
- Microsoft Excel Formulas and Structured References
- Excel Tables and PivotTables
- Data Segmentation and Business Analysis
- SQL Server Database Creation
- SQL Query Writing and Data Filtering
- Aggregate Functions and Grouped Analysis
- Business Requirements and Analytical Thinking
- Technical Documentation

## Conclusion

This project demonstrates an end-to-end retail data analysis workflow using Excel and SQL Server.

Starting with raw transaction data, I performed data quality checks, validated business calculations, created analytical columns, explored revenue performance using PivotTables, and developed SQL queries to answer business-related questions.

The project helped strengthen my practical understanding of data analysis, SQL querying, data validation, and converting raw data into actionable business insights.

**Future Enhancements:**
- Build an interactive Power BI dashboard.
- Analyze monthly and yearly revenue trends.
- Perform customer segmentation using age groups.
- Identify top-performing products and customer segments.
- Develop additional SQL queries using CTEs and window functions.
