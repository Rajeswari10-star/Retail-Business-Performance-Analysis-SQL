
# Retail Business Performance Analysis Using SQL

A Real-World Business Data Analytics Project Using MySQL

## 1. Project Overview

This project focuses on analysing retail business performance using SQL and two datasets: Orders and Products.

The objective is to transform raw transactional data into meaningful business insights that help management understand sales performance, profitability, customer behaviour and product performance.

This project simulates real-world assignments given to a Business Data Analyst by Sales Managers, Finance Managers, Product Managers and Business Heads.

## 2. Business Objectives

The key objectives of this project are:

- Analyse overall business sales and profitability.
- Identify high-performing and low-performing product categories.
- Evaluate state-wise sales performance.
- Analyse monthly revenue trends.
- Understand customer purchasing behaviour.
- Evaluate payment mode preferences.
- Identify loss-making product segments.
- Calculate category-wise profit margins.
- Analyse revenue contribution by category.
- Prepare business recommendations based on SQL findings.

## 3. Dataset Description

This project uses two datasets.

### Dataset 1: Orders

Contains 500 records and 5 columns.

| Column | Description |
|---|---|
| Order ID | Unique order identifier |
| Order Date | Date of purchase |
| CustomerName | Customer name |
| State | Customer's state |
| City | Customer's city |

### Dataset 2: Products

Contains 1,500 records and 7 columns.

| Column | Description |
|---|---|
| Order ID | Order identifier |
| Amount | Sales amount |
| Profit | Profit generated |
| Quantity | Units sold |
| Category | Product category |
| Sub-Category | Product sub-category |
| PaymentMode | Customer payment method |

### Data Relationship

Both datasets are connected using the common column `Order ID`.

```sql
SELECT *
FROM Orders o
INNER JOIN Products p
    ON o.`Order ID` = p.`Order ID`;
```

The Products dataset contains multiple product records for each order.

## 4. Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub

## 5. SQL Concepts Applied

The project demonstrates practical use of:

- SELECT, WHERE and ORDER BY
- Aggregate Functions: SUM, COUNT, AVG
- GROUP BY and HAVING
- INNER JOIN
- Subqueries
- Date Functions
- CASE WHEN
- Window Functions
- RANK and DENSE_RANK
- Revenue and Profit Margin Calculations

## 6. Business Problems Solved

| No. | Business Problem | Business Objective |
|---|---|---|
| 01 | Overall Business Performance | Evaluate revenue, profit and order performance |
| 02 | Category-wise Sales Analysis | Identify major revenue-generating categories |
| 03 | Top and Bottom Sub-Categories | Identify best and weakest product segments |
| 04 | State-wise Sales Analysis | Evaluate geographical performance |
| 05 | Payment Mode Analysis | Understand customer payment preferences |
| 06 | Monthly Sales Trend Analysis | Identify monthly sales patterns |
| 07 | Profitability and Loss Analysis | Identify loss-making segments |
| 08 | Customer Purchasing Behaviour | Identify valuable customers |
| 09 | Revenue Contribution Analysis | Measure category revenue contribution |
| 10 | Executive Business Performance Report | Consolidate business performance metrics |

## 7. Key Business Findings

Based on the initial analysis:

| KPI | Result |
|---|---:|
| Total Revenue | 437,771 |
| Total Profit | 36,963 |
| Total Quantity Sold | 5,615 |
| Unique Orders | 500 |
| Average Order Value | 875.54 |

### Category-wise Findings

- Electronics generated the highest revenue.
- Clothing generated the highest total profit.
- Electronics had the lowest profit margin among the three categories.

### Geographical Findings

- Maharashtra was the highest revenue-generating state.
- Madhya Pradesh generated higher profit than Maharashtra despite lower revenue.

### Business Risk

- Some sub-categories generated negative profit despite generating revenue.
- These segments require further investigation into pricing and cost structures.

## 8. Business Recommendations

Based on the analysis, management can consider:

1. Reviewing pricing and cost structures of low-margin categories.
2. Investigating loss-making sub-categories.
3. Strengthening high-performing geographical markets.
4. Monitoring monthly revenue and profitability.
5. Developing customer retention strategies.
6. Evaluating payment mode performance.
7. Improving profitability instead of focusing only on revenue growth.

## 9. Project Outcome

This project demonstrates how SQL can be used to solve practical business problems, analyse transactional data, identify performance gaps and convert data into actionable business recommendations.

The objective is not just to write SQL queries but to understand the business problem, analyse the data and communicate meaningful findings to stakeholders.

## 10. Author

**Rajeswari Burnwal**

Business Data Analyst

**Project:** Retail Business Performance Analysis Using SQL

**Technology:** MySQL | SQL | GitHub


