# Data Dictionary

This document describes the tables and columns used in the Retail Sales & Customer Analytics project.

## 1. Customers Table

| Column | Meaning |
|---|---|
| customer_id | Unique customer identifier (Primary Key) |
| customer_name | Customer's full name |
| email | Customer's email address (Unique) |
| customer_segment | Customer type: Consumer, Corporate, or Small Business |
| city | Customer's city |
| region | Customer's region |
| signup_date | Customer registration date |

## 2. Products Table

| Column | Meaning |
|---|---|
| product_id | Unique product identifier (Primary Key) |
| product_name | Name of the product |
| category | Product category |
| brand | Product brand |
| unit_price | Reference selling price per unit |
| unit_cost | Reference cost per unit |
| product_status | Current product status |

## 3. Orders Table

| Column | Meaning |
|---|---|
| order_id | Unique order identifier (Primary Key) |
| customer_id | Customer who placed the order (Foreign Key) |
| order_date | Date when the order was placed |
| order_status | Delivered, Shipped, Processing, Cancelled, or Returned |
| sales_channel | Sales channel: Online, Store, or Marketplace |
| payment_method | Payment method used by the customer |
| region | Region associated with the order |

## 4. Order_Items Table

| Column | Meaning |
|---|---|
| order_item_id | Unique order-item identifier (Primary Key) |
| order_id | Related order identifier (Foreign Key) |
| product_id | Related product identifier (Foreign Key) |
| quantity | Number of units purchased |
| unit_price | Selling price per unit recorded on the order item |
| discount_pct | Discount fraction (0.10 = 10%) |
| line_sales | Discounted revenue for the order item |
| line_cost | Cost of goods for the order item |
| line_profit | Calculated as line_sales minus line_cost |

## Business Calculation Rules

- **Line Sales:** quantity × unit_price × (1 − discount_pct)
- **Line Cost:** Total cost of goods for the order item.
- **Line Profit:** line_sales − line_cost.
- **Discount:** Stored as a decimal fraction, where 0.10 represents a 10% discount.

## Table Relationships

- `customers.customer_id` → `orders.customer_id`
- `orders.order_id` → `order_items.order_id`
- `products.product_id` → `order_items.product_id`
