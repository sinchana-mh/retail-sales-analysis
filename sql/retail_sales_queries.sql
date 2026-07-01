-- Retail Sales Analysis SQL Queries

-- 1. View all records
SELECT * FROM retail_sales_dataset;

-- 2. Total Sales
SELECT SUM(Total_Amount) AS Total_Sales
FROM retail_sales_dataset;

-- 3. Total Orders
SELECT COUNT(*) AS Total_Orders
FROM retail_sales_dataset;

-- 4. Average Sales
SELECT AVG(Total_Amount) AS Average_Sales
FROM retail_sales_dataset;

-- 5. Sales by Gender
SELECT Gender, SUM(Total_Amount) AS Total_Sales
FROM retail_sales_dataset
GROUP BY Gender;

-- 6. Sales by Product Category
SELECT Product_Category,
       SUM(Total_Amount) AS Total_Sales
FROM retail_sales_dataset
GROUP BY Product_Category
ORDER BY Total_Sales DESC;

-- 7. Top 5 Highest Sales
SELECT *
FROM retail_sales_dataset
ORDER BY Total_Amount DESC
LIMIT 5;

-- 8. Average Age of Customers
SELECT AVG(Age) AS Average_Age
FROM retail_sales_dataset;

-- 9. Monthly Sales
SELECT
MONTHNAME(Date) AS Month,
SUM(`Total Amount`) AS Monthly_Sales
FROM retail_sales_dataset
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);

-- 10. Sales by Age Group
SELECT
CASE
    WHEN Age < 20 THEN 'Under 20'
    WHEN Age BETWEEN 20 AND 29 THEN '20-29'
    WHEN Age BETWEEN 30 AND 39 THEN '30-39'
    WHEN Age BETWEEN 40 AND 49 THEN '40-49'
    ELSE '50+'
END AS Age_Group,
SUM(Total_Amount) AS Total_Sales
FROM retail_sales_dataset
GROUP BY Age_Group;