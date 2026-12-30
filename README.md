# Retail Sales & Customer Analytics (MySQL)

## Portfolio Project Overview

An end-to-end retail analytics project using MySQL 8.0+. The dataset is synthetic but designed to resemble a multi-region retailer. It contains customers, products, orders, and order-line transactions.

The project focuses on data validation, SQL-based business analysis, and generating actionable business insights.

## Dataset

- 1,000 customers
- 520 products
- 5,000 orders
- 8,803 order-item records
- Order dates across 2024–2026
- Five regions, five product categories, multiple sales channels and payment methods

## Repository Structure

- `01_create_database.sql` – Creates the database, tables, keys, and indexes.
- `02_load_data_template.sql` – Contains the CSV data-loading template.
- `Retail Sales & Customer Analytics project.sql` – Contains the 30 SQL business analysis questions and queries.
- `DATA_DICTIONARY.md` – Explains the database tables and columns.
- `README.md` – Project overview, methodology, and business insights.
- `customers.csv` – Customer dataset.
- `products.csv` – Product dataset.
- `orders.csv` – Orders dataset.
- `order_items.csv` – Order transaction details.

## Tools and Technologies

- MySQL 8.0+
- MySQL Workbench
- SQL
- CSV datasets

## Data Validation

Performed the following data validation checks:

- Row count validation
- NULL value validation
- Duplicate record validation
- Data type validation
- Relationship validation
- Data accuracy validation
- Basic business rule validation

## Setup

1. Install MySQL Server 8.0+ and MySQL Workbench.
2. Connect to your local MySQL Server using MySQL Workbench.
3. Open and execute `01_create_database.sql` to create the database and tables.
4. Open `02_load_data_template.sql` and replace the placeholder file paths with the actual locations of your four CSV files.
5. Execute the data-loading script to import the CSV files.
6. Open `Retail Sales & Customer Analytics project.sql` and execute the SQL analysis queries.

**Note:** Enable `LOCAL INFILE` in MySQL Server and client settings if required for CSV imports.

## Business Rules

- For the main sales and profit analysis, include orders with status `Shipped`, `Processing`, and `Delivered`.
- Exclude `Cancelled` and `Returned` orders from the main revenue and profit analysis.
- `line_sales` represents discounted revenue for each order item.
- `line_profit` is calculated as line sales minus line cost.
- Order status analysis also includes all statuses when specifically requested.

## Business Insights

### 1. Product Category Performance

- **Business Question:** Which product category generates the highest revenue?
- **Finding:** Electronics generates the highest revenue.
- **Business Recommendation:** Maintain sufficient Electronics inventory and explore opportunities to increase sales.

### 2. Regional Profit Performance

- **Business Question:** Which region generates the highest profit?
- **Finding:** The West region generates the highest profit.
- **Business Recommendation:** Study the successful sales practices in the West region and apply them to other regions.

### 3. Customer Segment Performance

- **Business Question:** Which customer segment generates the highest revenue?
- **Finding:** Corporate customers generate the highest revenue.
- **Business Recommendation:** Strengthen relationships with corporate customers and explore repeat and bulk orders.

### 4. Sales Channel Performance

- **Business Question:** Which sales channel generates the highest revenue?
- **Finding:** Marketplace generates the highest revenue.
- **Business Recommendation:** Strengthen the marketplace presence and improve customer engagement.

### 5. Payment Method Performance

- **Business Question:** Which payment method generates the highest revenue?
- **Finding:** UPI generates the highest revenue.
- **Business Recommendation:** Continue supporting UPI and ensure a smooth payment experience.

## Executive Summary – Key Business Findings

1. **Product Category:** Electronics generates the highest revenue.
2. **Regional Performance:** West generates the highest profit.
3. **Customer Segment:** Corporate customers generate the highest revenue.
4. **Sales Channel:** Marketplace generates the highest revenue.
5. **Payment Method:** UPI generates the highest revenue.

## Resume Project Description

**Retail Sales & Customer Analytics | MySQL**

- Designed a relational MySQL database using customers, products, orders, and order_items tables.
- Performed data validation, including NULL checks, duplicate checks, and relationship validation.
- Analysed sales, profitability, product performance, customer segments, regional performance, and monthly trends using SQL.
- Completed 30 business analysis questions and developed five business insights with recommendations based on the analysis.
