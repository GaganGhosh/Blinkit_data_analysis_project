# Blinkit Sales & Product Analysis

An end-to-end data analytics project focused on understanding quick-commerce order performance, revenue trends, geographic contribution, customer activity, and product-category performance using **PostgreSQL** and **Power BI**.

> **Data disclaimer:** This is a portfolio project built using a project/synthetic dataset. It is not official, confidential, or company-reported Blinkit data. The findings describe only the dataset used in this project.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Business Problem](#business-problem)
- [Project Objectives](#project-objectives)
- [Dataset Overview](#dataset-overview)
- [Tools and Technologies](#tools-and-technologies)
- [Data Model](#data-model)
- [Analysis Performed](#analysis-performed)
- [Power BI Report](#power-bi-report)
- [Key Business Metrics](#key-business-metrics)
- [Repository Structure](#repository-structure)
- [How to Use This Project](#how-to-use-this-project)
- [Assumptions and Definitions](#assumptions-and-definitions)
- [Future Improvements](#future-improvements)

---

## Project Overview

Quick-commerce businesses need to monitor order activity, revenue generation, delivery outcomes, and product demand across different locations and time periods. This project analyses order-level and customer-level data for a Blinkit-style quick-commerce business during **FY2026-27 (1 January 2026 to 31 December 2026)**.

PostgreSQL is used to structure and analyse the data through SQL queries. Power BI is used to build an interactive report that presents business performance through KPIs, charts, tables, and filters.

## Business Problem

The business needs a consolidated view of its sales and operational performance to answer questions such as:

- How many orders were recorded during the selected period?
- How much revenue was generated from delivered orders?
- How are order volume and revenue changing month over month?
- Which states and cities contribute the most revenue?
- Which product categories generate the highest revenue and item sales?
- What proportion of orders were delivered, cancelled, or recorded under other statuses?
- Which customers have the highest delivered-order activity and spending?

The analysis is intended to help stakeholders monitor performance, identify patterns, and determine areas that may require further investigation.

## Project Objectives

1. Measure overall order volume and delivered-order revenue.
2. Calculate average order value and delivery success rate.
3. Analyse monthly order and revenue trends.
4. Compare revenue performance across states and cities.
5. Evaluate product-category contribution by revenue, orders, and items sold.
6. Examine order-status distribution and cancellation/return reasons.
7. Identify high-activity customers using delivered-order behaviour.
8. Present the results in an interactive Power BI report.

## Dataset Overview

The project uses two related datasets:

| Dataset | Description |
|---|---|
| Orders | Transaction-level data containing order dates, location, status, payment mode, product category, item quantity, order value, discounts, delivery charges, and final amount paid. |
| Customers | Customer-level data containing customer profile, age group, location, city tier, signup date, preferred payment mode, customer segment, and order activity attributes. |

### Orders table — key columns

- `Order ID`
- `Order Date`
- `Order Time`
- `Customer ID`
- `State`
- `City`
- `Dark Store ID`
- `Order Status`
- `Payment Mode`
- `Product Category`
- `Number of Items in Order`
- `Order Value (INR)`
- `Discount Applied (INR)`
- `Delivery Charge (INR)`
- `Final Amount Paid (INR)`
- `Cancellation/Return Reason`

### Customers table — key columns

- `Customer ID`
- `Customer Name`
- `Gender`
- `Age Group`
- `State`
- `City`
- `City Tier`
- `Signup Date`
- `Preferred Payment Mode`
- `Total Orders in FY2026-27`
- `Customer Segment`
- `Last Order Date in FY2026-27`

**Reporting period:** 1 January 2026 – 31 December 2026 (FY2026-27).

## Tools and Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data querying, aggregation, joins, CTEs, and window functions |
| Power BI | Data modelling, DAX measures, visualisations, and interactive reporting |

## Data Model

The project contains two tables:

- **`orders`** — transaction-level order data.
- **`customers`** — customer-level attributes.

The tables are related through `Customer ID`:

```sql
ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY ("Customer ID")
REFERENCES customers("Customer ID");
```

The relationship allows order activity to be analysed alongside customer attributes. Ensure that `customers.Customer ID` is unique and that every non-null `orders.Customer ID` used in the relationship has a matching customer record.

## Analysis Performed

The SQL analysis file includes queries for:

| # | Analysis | Business purpose |
|---:|---|---|
| 1 | Overall dataset overview | Count unique orders, customers, categories, states, and cities |
| 2 | Order-status distribution | Understand the percentage contribution of each order status |
| 3 | Duplicate order ID check | Inspect potential duplicate order identifiers |
| 4 | Total sales and average order value | Measure delivered-order count and average paid amount |
| 5 | Monthly revenue analysis | Track revenue from delivered orders by month |
| 6 | State-wise revenue | Compare revenue and average order value across states |
| 7 | Top 10 cities by revenue | Identify leading cities by delivered-order revenue |
| 8 | Monthly order trend | Track order volume by month |
| 9 | Category-wise revenue | Compare category order count, revenue, and average order value |
| 10 | Top 10 customers | Rank customers by delivered-order count and paid amount using a CTE and `ROW_NUMBER()` |

## Power BI Report

The Power BI file contains a three-page report canvas. The project problem statement defines the intended analytical structure below; use the final report page titles and visuals in the PBIX as the source of truth if they differ from these working labels.

### Dashboard 1 — Executive Summary

Designed to provide a high-level view of business performance.

**Core KPIs specified for the project:**
- Total Orders
- Total Revenue
- Average Order Value (AOV)
- Delivery Success Rate

### Dashboard 2 — Business Overview

Designed to explore business performance across time and geography.

**Planned analysis:**
- Monthly Revenue Trend
- Monthly Order Trend
- State-wise Revenue Analysis
- City-tier Revenue Distribution
- Order Status Distribution
- Date-wise Revenue Detail

**Filters specified in the project requirements:**
- State
- City Tier
- Quarter

### Dashboard 3 — Product Category Details

Designed to compare product-category performance.

**Core metrics:**
- Category Revenue
- Total Items Sold
- Category AOV
- Total Categories

**Planned visualisations:**
- Items Sold by Product Category
- Revenue by Product Category
- Category Revenue Trend
- Product Category Performance Table

---

## Key Business Metrics

The following definitions should be applied consistently in SQL and Power BI. Confirm that the DAX measures in the PBIX follow the same logic before publishing final results.

| Metric | Definition |
|---|---|
| Total Orders | Count of unique `Order ID` values in the selected filter context |
| Delivered Orders | Count of orders where `Order Status` is `Delivered` |
| Total Revenue | Sum of `Final Amount Paid (INR)` for orders with status `Delivered` |
| Average Order Value | Delivered-order revenue divided by delivered-order count |
| Delivery Success Rate | Delivered orders divided by total orders, multiplied by 100 |
| Category Revenue | Delivered-order revenue grouped by `Product Category` |
| Total Items Sold | Sum of `Number of Items in Order`, using the agreed order-status inclusion rule |
| Category AOV | Category revenue divided by the corresponding delivered-order count |

**Important:** The SQL file currently filters revenue and average order value calculations to `Order Status = 'Delivered'`. Keep this rule consistent when comparing SQL outputs with Power BI results. For delivery success rate, define the denominator explicitly as all orders in the selected context.

## Repository Structure

A suggested GitHub repository structure:

```text
Blinkit-Sales-Product-Analysis/
│
├── README.md
│
├── Problem-Statement/
│   └── Blinkit_Project_Problem_Statement.pdf
│
├── SQL/
│   └── Blinkit_Analysis.sql
│
├── Power-BI/
│   └── Blinkit_Dashboard.pbix
│
├── Dataset/
│   ├── orders.csv
│   └── customers.csv
│
└── Screenshots/
    ├── executive-summary.png
    ├── business-overview.png
    └── product-category-details.png
```

Rename files or folders as needed to match the actual files you upload. Do not include raw data if it is restricted, confidential, too large for GitHub, or contains personal information.

## How to Use This Project

### 1. Set up the database

1. Install PostgreSQL and open pgAdmin or your preferred SQL client.
2. Create a project database.
3. Import the orders and customers CSV files into their respective tables.
4. Check column names and data types against the table definitions in the SQL script.
5. Create the primary-key and foreign-key relationships.

### 2. Run the SQL analysis

1. Open the SQL analysis file in pgAdmin or another PostgreSQL client.
2. Execute the queries after confirming that the tables and columns are loaded correctly.
3. Review the output of each query.
4. Validate key totals against the source data and Power BI report.

### 3. Open the Power BI report

1. Open the `.pbix` file in Power BI Desktop.
2. If required, update the data-source paths or database connection.
3. Refresh the data.
4. Check relationships, measures, slicers, and visual interactions.
5. Compare KPI results with the corresponding SQL outputs.

## Assumptions and Definitions

- The reporting period is 1 January 2026 to 31 December 2026.
- Revenue is calculated using `Final Amount Paid (INR)` for delivered orders.
- Cancelled and other non-delivered orders are excluded from delivered-order revenue and AOV.
- Order counts should use distinct order identifiers where duplicate records are possible.
- Category-level item totals must use a clearly stated order-status inclusion rule.
- Customer rankings in the supplied SQL are based on delivered-order count, with delivered paid amount used as a secondary sort.
- The dataset is for portfolio analysis and does not represent verified Blinkit operational performance.

## Future Improvements

- Add data-quality checks for null values, duplicate IDs, invalid dates, and inconsistent order statuses.
- Validate referential integrity between the orders and customers tables.
- Add customer retention, repeat-purchase, and cohort analysis.
- Analyse cancellation and return reasons by location and product category.
- Add month-over-month and year-over-year comparisons where the data period supports them.
- Document DAX measures and reconcile Power BI metrics with SQL outputs.
- Add dashboard screenshots and a concise list of validated business findings.

---

## Author

**Project:** Blinkit Sales & Product Analysis  
**Domain:** Quick Commerce / E-commerce Analytics  
**Tools:** PostgreSQL, SQL, Power BI

