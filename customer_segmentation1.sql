USE customer_project;

-- Total Customers
SELECT COUNT(*) AS Total_Customers
FROM mall_customers;

-- Average Age
SELECT AVG(Age) AS Avg_Age
FROM mall_customers;

-- Average Income
SELECT AVG(`Annual Income (k$)`) AS Avg_Income
FROM mall_customers;

-- Average Spending Score
SELECT AVG(`Spending Score (1-100)`) AS Avg_Spending
FROM mall_customers;

-- Customer Count by Genre
SELECT Genre,
       COUNT(*) AS Total_Customers
FROM mall_customers
GROUP BY Genre;

-- Average Spending by Genre
SELECT Genre,
       AVG(`Spending Score (1-100)`) AS Avg_Spending
FROM mall_customers
GROUP BY Genre;

-- Age Groups
SELECT
CASE
    WHEN Age < 25 THEN 'Young'
    WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
    ELSE 'Older'
END AS Age_Group,
COUNT(*) AS Customers
FROM mall_customers
GROUP BY Age_Group;

-- Spending Categories
SELECT
CASE
    WHEN `Spending Score (1-100)` >= 80 THEN 'High'
    WHEN `Spending Score (1-100)` >= 50 THEN 'Medium'
    ELSE 'Low'
END AS SpendingCategory,
COUNT(*) AS Customers
FROM mall_customers
GROUP BY SpendingCategory;

-- High Value Customers
SELECT *
FROM mall_customers
WHERE `Annual Income (k$)` > 70
AND `Spending Score (1-100)` > 70;

-- Top 10 Highest Spending Customers
SELECT *
FROM mall_customers
ORDER BY `Spending Score (1-100)` DESC
LIMIT 10;