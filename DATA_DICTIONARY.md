# Data Dictionary

| Table | Column | Meaning |
|---|---|---|
| customers | customer_id | Unique customer key |
| customers | customer_segment | Consumer, Corporate, Small Business |
| customers | signup_date | Customer registration date |
| products | product_id | Unique product key |
| products | unit_price / unit_cost | Reference selling price and cost |
| orders | order_id | Unique order key |
| orders | order_status | Delivered, Shipped, Processing, Cancelled, Returned |
| orders | sales_channel | Online, Store, Marketplace |
| order_items | quantity | Units purchased on the line |
| order_items | discount_pct | Discount fraction (0.10 = 10%) |
| order_items | line_sales | Discounted revenue for the line |
| order_items | line_cost | Cost of goods for the line |
| order_items | line_profit | line_sales minus line_cost |
