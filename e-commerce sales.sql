CREATE DATABASE ecommerce_project;
USE ecommerce_project;

-- creating a table for database
CREATE TABLE sales (
    Order_Date DATE,
    Product_Category VARCHAR(100),
    Price DECIMAL(10, 2),
    Discount_Percent DECIMAL(5, 2),
    Customer_Segment VARCHAR(50),
    Marketing_Spend DECIMAL(10, 2),
    Units_Sold INT
);

/* solving the business problemes 
question 1.  What is monthly revenue and order volume trend for 2023? */
SELECT 
    MONTHNAME(Order_Date) AS Month, 
    COUNT(*) AS Order_Volume,
    CONCAT('$', FORMAT(SUM(Price * Units_Sold * (1 - Discount_Percent/100)), 2)) AS Monthly_Revenue
FROM sales
WHERE YEAR(Order_Date) = 2023
GROUP BY Month, MONTH(Order_Date)
ORDER BY MONTH(Order_Date);

-- question 2. Which customer segments and product categories are most profitable?
SELECT 
    Customer_Segment, 
    Product_Category, 
    ROUND(SUM(Price * Units_Sold * (1 - Discount_Percent/100)), 2) AS Total_Revenue
FROM sales
GROUP BY Customer_Segment, Product_Category
ORDER BY Total_Revenue DESC;

/* question 3. Which marketing channels deliver the highest revenue per unit of marketing 
spend? */
SELECT 
    Product_Category,
    ROUND(SUM(Price * Units_Sold * (1 - Discount_Percent/100)) / SUM(Marketing_Spend), 2) AS ROAS
FROM sales
GROUP BY Product_Category
ORDER BY ROAS DESC;

/* question 4.  What is average order value (AOV) by customer segment? */
SELECT 
    Customer_Segment, 
    ROUND(AVG(Price * Units_Sold * (1 - Discount_Percent/100)), 2) AS AOV
FROM sales
GROUP BY Customer_Segment
ORDER BY AOV DESC;

/* dashboard view of these business problems */
CREATE OR REPLACE VIEW vw_sales_dashboard AS
SELECT 
    Order_Date,
    Product_Category,
    Customer_Segment,
    ROUND((Price * Units_Sold * (1 - Discount_Percent/100)), 2) AS Net_Revenue,
    Marketing_Spend,
    Units_Sold
FROM sales;

-- To test it:
SELECT * FROM vw_sales_dashboard;