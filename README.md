# sql_Project

# TheLook E-commerce | SQL Business Analysis

**SQL Data Analytics Project | Google BigQuery | Junior Data Analyst Portfolio**

Analyzing e-commerce product performance, customer orders, and sales contribution across product categories using SQL.

---

## Project Overview

This project explores the **TheLook E-commerce** dataset using SQL to extract business insights from product, customer, order, and transaction data.

The analysis focuses on understanding product distribution, identifying premium products, examining customer order information, and evaluating sales performance across product categories.

By applying fundamental SQL techniques, this project demonstrates how raw relational data can be transformed into meaningful business information to support product management, marketing, CRM, and business decision-making.

## Business Objectives

The project addresses five key business questions:

| No. | Business Question | Business Team |
|---|---|---|
| 01 | What are the characteristics of products available in the catalog? | Product |
| 02 | Which products have a retail price above 100? | Marketing |
| 03 | Which product categories contain the most products? | Product |
| 04 | Which customers are associated with each order? | CRM |
| 05 | Which product categories generate the highest total sales value? | Business Management |

## Dataset

**Source:** Google BigQuery Public Dataset

**Dataset ID:** `bigquery-public-data.thelook_ecommerce`

Four relational tables were used in this analysis:

| Table | Description |
|---|---|
| `products` | Product information, including name, category, department, brand, and retail price. |
| `users` | Customer information, including user ID and customer names. |
| `orders` | Order information, including order ID, customer ID, order status, and creation date. |
| `order_items` | Transaction-level information, including product ID and sale price. |

## Tools & Technologies

- **Google BigQuery** – SQL query execution and data exploration.
- **SQL** – Data retrieval, filtering, aggregation, sorting, and table joins.
- **GitHub** – Project documentation and version-controlled portfolio repository.

## SQL Techniques Applied

This project covers fundamental SQL concepts through practical business scenarios.

| SQL Concept | Application |
|---|---|
| SELECT & FROM | Retrieving relevant product and customer information. |
| WHERE | Filtering premium products based on retail price. |
| ORDER BY & DESC | Ranking products and sales categories. |
| LIMIT | Restricting query output. |
| COUNT() | Measuring product distribution by category. |
| GROUP BY | Aggregating data by product category. |
| SUM() | Calculating total sales value. |
| INNER JOIN | Combining customer-order and product-transaction data. |
| Table Aliases | Improving query readability and organization. |

## Key Business Insights

The following findings are based on the executed SQL queries and the displayed query results.

### 1. Outerwear & Coats Leads Sales Performance

Outerwear & Coats recorded the highest total sales value among the displayed product categories, reaching approximately **1.32 million**, followed by Jeans at approximately **1.24 million**.

This indicates that these two categories contribute substantial sales value compared with the other categories shown in the results.

**Business Recommendation:**
- Prioritize sales performance monitoring for Outerwear & Coats and Jeans.
- Evaluate product availability and inventory planning for these categories.
- Consider targeted marketing campaigns to maintain sales performance.

### 2. Sales Value Varies Across Product Categories

The displayed results show differences in sales value across product categories.

For example:
- Outerwear & Coats: approximately 1.32 million.
- Jeans: approximately 1.24 million.
- Sweaters: approximately 0.81 million.
- Swim: approximately 0.64 million.
- Suits & Sport Coats: approximately 0.64 million.

The gap between the leading categories and other categories suggests different levels of sales contribution across the product catalog.

**Business Recommendation:**
- Evaluate the performance of each category to identify growth opportunities.
- Investigate lower-performing categories using additional metrics such as units sold and average selling price.
- Develop category-specific marketing strategies based on actual performance.

*Note: These values represent aggregated `sale_price` from order items, not necessarily completed-order revenue or net profit. The displayed figures are approximate because the query results were truncated in the screenshot.*

## Business Analysis Approach

The project follows a structured analytical workflow:

1. **Data Exploration** – Explore the available tables and understand their structure.
2. **Data Retrieval** – Select relevant columns based on business requirements.
3. **Data Filtering** – Identify premium products using specific price criteria.
4. **Data Aggregation** – Measure product distribution and sales value by category.
5. **Data Integration** – Connect customer information with orders and products with order items.
6. **Business Interpretation** – Translate query results into findings and actionable recommendations.

## Repository Structure

```text
thelook-ecommerce-sql/
│
├── README.md
│
└── queries/
    └── thelook_ecommerce_analysis.sql
```

## Project Scope & Limitations

This project focuses on fundamental SQL analysis, covering basic data exploration, filtering, aggregation, and simple table joins.

The analysis does not yet include:
- Sales trends over time.
- Customer segmentation and purchasing behavior.
- Profit margin analysis.
- Product return and cancellation rate analysis.
- Advanced SQL techniques such as CTEs and window functions.

These areas can be explored in future project iterations to develop a deeper understanding of e-commerce business performance.

## Conclusion

This project demonstrates the application of fundamental SQL techniques to answer practical business questions using a real-world-style e-commerce dataset.

Through product exploration, customer-order integration, and category-level sales analysis, the project highlights how SQL can support data-driven business understanding and decision-making.

**Key Takeaway:** Data analysis is not only about retrieving and aggregating data, but also about translating findings into meaningful business insights and recommendations.

---

**Project Category:** Data Analytics | SQL | E-commerce Analytics  
**Dataset:** TheLook E-commerce – Google BigQuery Public Dataset  
**Author:** Junior Data Analyst Portfolio
