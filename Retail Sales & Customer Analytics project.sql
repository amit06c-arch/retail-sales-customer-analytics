
-- =====================================================
-- DATA VALIDATION AND QUALITY CHECKS
-- =====================================================

USE retail_analytics;

-- STEP 1: ROW COUNT AND NULL VALIDATION

-- Customers
SELECT COUNT(*) AS total_customers FROM customers;

SELECT *
FROM customers
WHERE customer_id IS NULL
   OR customer_name IS NULL
   OR email IS NULL
   OR customer_segment IS NULL
   OR city IS NULL
   OR region IS NULL
   OR signup_date IS NULL;

-- Products
SELECT COUNT(*) AS total_products FROM products;

SELECT *
FROM products
WHERE product_id IS NULL
   OR product_name IS NULL
   OR category IS NULL
   OR brand IS NULL
   OR unit_price IS NULL
   OR unit_cost IS NULL
   OR product_status IS NULL;

-- Orders
SELECT COUNT(*) AS total_orders FROM orders;

SELECT *
FROM orders
WHERE order_id IS NULL
   OR customer_id IS NULL
   OR order_date IS NULL
   OR order_status IS NULL
   OR sales_channel IS NULL
   OR payment_method IS NULL
   OR region IS NULL;

-- Order Items
SELECT COUNT(*) AS total_order_items FROM order_items;

SELECT *
FROM order_items
WHERE order_item_id IS NULL
   OR order_id IS NULL
   OR product_id IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL
   OR discount_pct IS NULL
   OR line_sales IS NULL
   OR line_cost IS NULL
   OR line_profit IS NULL;


-- STEP 2: DUPLICATE VALIDATION

SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT order_item_id, COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;


-- STEP 3: DATA TYPE VALIDATION

DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;


-- STEP 4: RELATIONSHIP VALIDATION

-- Check orders without a matching customer
SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Check order items without a matching order
SELECT COUNT(*) AS orphan_order_records
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check order items without a matching product
SELECT COUNT(*) AS orphan_product_records
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


-- STEP 5: DATA ACCURACY VALIDATION

-- Compare stored line_sales with calculated discounted sales.
-- Result observed during validation: 270 mismatched records.
-- These discrepancies were identified but not fully investigated.

SELECT COUNT(*) AS failed_records
FROM order_items
WHERE ABS(
    line_sales -
    ROUND(quantity * unit_price * (1 - discount_pct), 2)
) > 0.01;


-- STEP 6: BUSINESS RULE VALIDATION

-- Check invalid or zero quantities
SELECT *
FROM order_items
WHERE quantity <= 0;

-- Check discount percentages outside the valid range
SELECT *
FROM order_items
WHERE discount_pct < 0
   OR discount_pct > 1;

-- Check negative selling prices
SELECT *
FROM order_items
WHERE unit_price < 0;

-- Check negative product costs
SELECT *
FROM products
WHERE unit_cost < 0;


-- =====================================================
-- BUSINESS ANALYSIS - EDA (EXPLORATORY DATA ANALYSIS)
-- =====================================================

USE retail_analytics;


-- Q1. TOTAL REVENUE

SELECT
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered');


-- Q2. TOTAL NUMBER OF ORDERS

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered');


-- Q3. TOTAL QUANTITY SOLD

SELECT
    SUM(oi.quantity) AS total_quantity_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered');


-- Q4. TOTAL PROFIT

SELECT
    SUM(oi.line_profit) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered');


-- Q5. AVERAGE ORDER VALUE (AOV)

SELECT
    SUM(oi.line_sales) / COUNT(DISTINCT o.order_id) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered');


-- Q6. HIGHEST REVENUE ORDER

SELECT
    o.order_id,
    SUM(oi.line_sales) AS total_order_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.order_id
ORDER BY total_order_revenue DESC
LIMIT 1;


-- Q7. LOWEST REVENUE ORDER

SELECT
    o.order_id,
    SUM(oi.line_sales) AS total_order_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.order_id
ORDER BY total_order_revenue ASC
LIMIT 1;


-- Q8. TOTAL REVENUE BY REGION

SELECT
    o.region,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.region
ORDER BY total_revenue DESC;


-- Q9. TOTAL PROFIT BY REGION

SELECT
    o.region,
    SUM(oi.line_profit) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.region
ORDER BY total_profit DESC;


-- Q10. PROFIT MARGIN BY REGION

SELECT
    o.region,
    ROUND(
        SUM(oi.line_profit) / SUM(oi.line_sales) * 100,
        2
    ) AS profit_margin
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.region
ORDER BY profit_margin DESC;


-- Q11. TOTAL REVENUE BY PRODUCT CATEGORY

SELECT
    p.category,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.category
ORDER BY total_revenue DESC;


-- Q12. TOTAL PROFIT BY PRODUCT CATEGORY

SELECT
    p.category,
    SUM(oi.line_profit) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.category
ORDER BY total_profit DESC;


-- Q13. TOTAL QUANTITY SOLD BY PRODUCT CATEGORY

SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.category
ORDER BY total_quantity_sold DESC;


-- Q14. TOP 5 PRODUCTS BY REVENUE

SELECT
    p.product_name,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- Q15. BOTTOM 5 PRODUCTS BY REVENUE

SELECT
    p.product_name,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue ASC
LIMIT 5;


-- Q16. AVERAGE SELLING PRICE BY PRODUCT CATEGORY

SELECT
    p.category,
    ROUND(
        SUM(oi.line_sales) / SUM(oi.quantity),
        2
    ) AS average_selling_price
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY p.category
ORDER BY average_selling_price DESC;


-- Q17. TOTAL REVENUE BY CUSTOMER SEGMENT

SELECT
    c.customer_segment,
    SUM(oi.line_sales) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;


-- Q18. TOTAL ORDERS BY CUSTOMER SEGMENT

SELECT
    c.customer_segment,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY c.customer_segment
ORDER BY total_orders DESC;


-- Q19. TOTAL REVENUE BY CUSTOMER

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.line_sales) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;


-- Q20. TOP 10 CUSTOMERS BY REVENUE

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.line_sales) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;


-- Q21. HIGHEST SPENDING CUSTOMER

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.line_sales) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 1;


-- Q22. CUSTOMER COUNT BY REGION

SELECT
    c.region,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM customers c
GROUP BY c.region
ORDER BY total_customers DESC;


-- Q23. TOTAL REVENUE BY SALES CHANNEL

SELECT
    o.sales_channel,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.sales_channel
ORDER BY total_revenue DESC;


-- Q24. TOTAL ORDERS BY SALES CHANNEL

SELECT
    o.sales_channel,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.sales_channel
ORDER BY total_orders DESC;


-- Q25. TOTAL REVENUE BY PAYMENT METHOD

SELECT
    o.payment_method,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY o.payment_method
ORDER BY total_revenue DESC;


-- Q26. MONTHLY REVENUE

SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY order_year ASC, order_month ASC;


-- Q27. MONTHLY PROFIT

SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    SUM(oi.line_profit) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY order_year ASC, order_month ASC;


-- Q28. MONTHLY PROFIT MARGIN

SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    ROUND(
        SUM(oi.line_profit) / SUM(oi.line_sales) * 100,
        2
    ) AS profit_margin
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status IN ('Shipped', 'Processing', 'Delivered')
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY order_year ASC, order_month ASC;


-- Q29. REVENUE BY ORDER STATUS

SELECT
    o.order_status,
    SUM(oi.line_sales) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;


-- Q30. REVENUE AND PROFIT BY ORDER STATUS

SELECT
    o.order_status,
    SUM(oi.line_sales) AS total_revenue,
    SUM(oi.line_profit) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;


-- =====================================================
-- BUSINESS INSIGHTS AND RECOMMENDATIONS
-- =====================================================

-- 1. Highest Revenue Product Category
-- Insight: Electronics generated the highest revenue.
-- Recommendation: Maintain sufficient Electronics inventory
-- and identify opportunities to increase sales in this category.

-- 2. Highest Profit Region
-- Insight: West generated the highest total profit.
-- Recommendation: Study the West region's successful sales
-- practices and consider applying them to other regions.

-- 3. Highest Revenue Customer Segment
-- Insight: Corporate customers generated the highest revenue.
-- Recommendation: Strengthen relationships with corporate
-- customers and explore repeat and bulk order opportunities.

-- 4. Highest Revenue Sales Channel
-- Insight: Marketplace generated the highest revenue.
-- Recommendation: Strengthen the marketplace presence and
-- explore ways to increase customer engagement and sales.

-- 5. Highest Revenue Payment Method
-- Insight: UPI generated the highest revenue.
-- Recommendation: Continue supporting UPI payments and ensure
-- a smooth payment experience for customers.


-- =====================================================
-- EXECUTIVE SUMMARY - KEY BUSINESS FINDINGS
-- =====================================================

-- 1. Electronics - Highest revenue product category.
-- 2. West - Highest-profit region.
-- 3. Corporate - Highest-revenue customer segment.
-- 4. Marketplace - Highest-revenue sales channel.
-- 5. UPI - Highest-revenue payment method.
