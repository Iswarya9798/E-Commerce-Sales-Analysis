-- ABC Technologies | DA001 E-Commerce Sales Analysis | MySQL 8.0
-- Run SECTION 1 first. Import the CSV into staging_raw using MySQL Workbench.
-- Then run SECTION 2 and SECTION 3. The raw CSV contains 20 rows.

CREATE DATABASE IF NOT EXISTS da001_ecommerce;
USE da001_ecommerce;

-- SECTION 1: Create an empty staging table. Do not drop it after importing.
CREATE TABLE IF NOT EXISTS staging_raw (
    Order_ID INT,
    Order_Date VARCHAR(40),
    Customer_Name VARCHAR(100),
    City VARCHAR(100),
    Product VARCHAR(100),
    Quantity DECIMAL(10,2),
    Unit_Price DECIMAL(12,2)
);

-- PAUSE HERE:
-- Use Table Data Import Wizard to import data/raw_ecommerce_sales.csv
-- into da001_ecommerce.staging_raw. Confirm that 20 rows were imported.

-- SECTION 2: Clean data and remove only exact duplicate transaction rows.
DROP TABLE IF EXISTS sales_cleaned;

CREATE TABLE sales_cleaned AS
SELECT
    Order_ID,
    CASE
        WHEN Order_Date REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
            THEN STR_TO_DATE(Order_Date, '%Y-%m-%d')
        WHEN Order_Date REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
            THEN STR_TO_DATE(Order_Date, '%d/%m/%Y')
        WHEN Order_Date REGEXP '^[0-9]{4}/[0-9]{2}/[0-9]{2}$'
            THEN STR_TO_DATE(Order_Date, '%Y/%m/%d')
        WHEN Order_Date REGEXP '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
            THEN STR_TO_DATE(Order_Date, '%d-%b-%Y')
        ELSE NULL
    END AS Order_Date,
    NULLIF(TRIM(Customer_Name), '') AS Customer_Name,
    CASE LOWER(TRIM(City))
        WHEN 'bangalore' THEN 'Bengaluru'
        WHEN 'bengaluru' THEN 'Bengaluru'
        WHEN 'chennai' THEN 'Chennai'
        WHEN 'coimbatore' THEN 'Coimbatore'
        WHEN 'madurai' THEN 'Madurai'
        ELSE TRIM(City)
    END AS City,
    CONCAT(UPPER(LEFT(TRIM(Product), 1)),
           LOWER(SUBSTRING(TRIM(Product), 2))) AS Product,
    Quantity,
    Unit_Price,
    CASE
        WHEN Quantity IS NULL OR Unit_Price IS NULL THEN NULL
        ELSE Quantity * Unit_Price
    END AS Revenue
FROM (
    SELECT s.*,
        ROW_NUMBER() OVER (
            PARTITION BY Order_ID, Order_Date, Customer_Name, City,
                         Product, Quantity, Unit_Price
            ORDER BY Order_ID
        ) AS rn
    FROM staging_raw AS s
) AS deduplicated
WHERE rn = 1;

-- SECTION 3: Validate row counts and calculate KPIs.
SELECT
    (SELECT COUNT(*) FROM staging_raw) AS Raw_Rows,
    COUNT(*) AS Cleaned_Transactions,
    COUNT(Revenue) AS Complete_Revenue_Orders,
    SUM(Quantity) AS Total_Units,
    SUM(Revenue) AS Total_Revenue_INR,
    AVG(Revenue) AS Average_Revenue_Per_Complete_Order
FROM sales_cleaned;

SELECT Product, SUM(Revenue) AS Total_Revenue_INR
FROM sales_cleaned
GROUP BY Product
ORDER BY Total_Revenue_INR DESC;

SELECT City, SUM(Revenue) AS Total_Revenue_INR
FROM sales_cleaned
GROUP BY City
ORDER BY Total_Revenue_INR DESC;

SELECT *
FROM sales_cleaned
WHERE Customer_Name IS NULL
   OR Quantity IS NULL
   OR Unit_Price IS NULL
   OR Order_Date IS NULL;
