-- Run after 01_create_database.sql.
-- Update the file paths below to the absolute paths on your computer.
-- In MySQL Workbench, enable local_infile if your setup requires it.
USE retail_analytics;
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/retail_sql_portfolio/data/customers.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(customer_id, customer_name, email, customer_segment, city, region, signup_date);

LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/retail_sql_portfolio/data/products.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(product_id, product_name, category, brand, unit_price, unit_cost, product_status);

LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/retail_sql_portfolio/data/orders.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(order_id, customer_id, order_date, order_status, sales_channel, payment_method, region);

LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/retail_sql_portfolio/data/order_items.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(order_item_id, order_id, product_id, quantity, unit_price, discount_pct, line_sales, line_cost, line_profit);
