# Retail Sales & Customer Analytics (MySQL)

## Portfolio project overview
An end-to-end retail analytics project using MySQL 8.0+. The dataset is synthetic but designed to resemble a multi-region retailer. It contains customers, products, orders, and order-line transactions.

## Dataset
- 1,000 customers
- 520 products
- 5,000 orders
- Variable order-line records (typically 1–4 per order)
- Order dates across 2024–2026
- Five regions, five product categories, multiple channels and payment methods

## Repository structure
- `sql/01_create_database.sql` — creates database, tables, keys, and indexes
- `sql/02_load_data_template.sql` — CSV import template; replace file paths
- `sql/03_analysis_queries.sql` — starter KPI and business analysis queries
- `data/*.csv` — source datasets

## Requirements
- MySQL Server 8.0+
- MySQL Workbench (recommended)
- Enable `LOCAL INFILE` for CSV import if needed

## Setup
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open and execute `sql/01_create_database.sql`.
3. In `sql/02_load_data_template.sql`, replace `C:/REPLACE_WITH_PATH/...` with the actual absolute path to this project's `data` folder.
4. Run the load script. If `LOCAL INFILE` is disabled, enable it in the MySQL client connection settings and server configuration, then reconnect.
5. Run the row-count checks at the top of `sql/03_analysis_queries.sql`.
6. Execute the analysis queries and save result screenshots or exports for your portfolio.

## Business rules
- For the main sales and profit KPIs, exclude orders with status `Cancelled` or `Returned`.
- `line_sales` is the discounted line revenue: quantity × unit price × (1 − discount).
- `line_profit` is line sales minus line cost.
- `Shipped`, `Processing`, and `Delivered` are included in the starter recognized-sales definition. In a real company, confirm revenue recognition rules with Finance before reporting.

## Suggested next project milestones
1. Validate data quality and reconcile totals.
2. Build 25–40 additional business questions.
3. Add customer RFM segmentation and cohort retention.
4. Add product contribution, regional trends, and return/cancellation analysis.
5. Write an executive summary with 5–8 evidence-backed recommendations.
6. Publish scripts, data dictionary, and screenshots to GitHub.

## Resume bullet (use only after completing and validating the work)
**Retail Sales & Customer Analytics | MySQL**
- Designed a relational MySQL database across customer, product, order, and transaction tables with primary/foreign keys and indexes.
- Analysed sales, profitability, customer value, product performance, and regional trends using joins, CTEs, aggregations, and window functions.
- Developed business KPIs and recommendations from a multi-year retail transaction dataset.
