# Customer Segmentation Analysis Using SQL

## Project Overview

This project analyzes customer behavior using SQL and customer segmentation techniques. The goal is to identify different customer groups based on age, spending patterns, and income levels.

## Objectives

* Analyze customer demographics
* Identify high-value customers
* Segment customers by age group
* Classify customers based on spending behavior
* Generate business insights and recommendations

## Dataset

Dataset Used: Mall Customers Dataset

### Dataset Columns

* CustomerID
* Genre
* Age
* Annual Income (k$)
* Spending Score (1-100)

## Tools Used

* MySQL Workbench
* SQL
* GitHub

## SQL Analysis Performed

### 1. Total Customer Count

Calculated the total number of customers in the dataset.

### 2. Average Customer Age

Calculated the average age of customers.

### 3. Average Annual Income

Calculated the average annual income of customers.

### 4. Average Spending Score

Calculated the average spending score of customers.

### 5. Customer Segmentation by Age

Customers were grouped into:

* Young (< 25 years)
* Adult (25–40 years)
* Older (> 40 years)

### 6. Spending Category Analysis

Customers were categorized as:

* High Spenders
* Medium Spenders
* Low Spenders

### 7. High-Value Customer Identification

Customers with:

* Annual Income > 70k
* Spending Score > 70

were identified as high-value customers.

## Project Structure

Customer-Segmentation-Analysis/

├── SQL/

│ └── customer_segmentation.sql

├── Dataset/

│ └── Mall_Customers.csv

├── Screenshots/

│ ├── total_customers.png

│ ├── age_segmentation.png

│ ├── spending_categories.png

│ └── high_value_customers.png

└── README.md

## Sample Queries

### Total Customers

```sql
SELECT COUNT(*) AS Total_Customers
FROM mall_customers;
```

### Age Segmentation

```sql
SELECT
CASE
    WHEN Age < 25 THEN 'Young'
    WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
    ELSE 'Older'
END AS Age_Group,
COUNT(*) AS Customers
FROM mall_customers
GROUP BY Age_Group;
```

## Key Insights

* Adult customers represent the largest customer segment.
* High spenders contribute significantly to overall business value.
* Customers with higher income generally have higher spending scores.
* Customer behavior varies across different age groups.

## Business Recommendations

* Develop loyalty programs for high-value customers.
* Offer personalized promotions to medium spenders.
* Create targeted marketing campaigns for different age groups.
* Focus retention efforts on customers with high spending scores.
