-- Sales Analytics SQL Queries
-- Table: sales(order_id, order_date, region, city, category, product, quantity,
--              unit_price, discount_pct, revenue, cost, profit, channel, payment_method)

-- 1. Total KPIs
SELECT COUNT(*) AS total_orders,
       SUM(revenue) AS total_revenue,
       SUM(profit) AS total_profit,
       AVG(revenue) AS avg_order_value
FROM sales;

-- 2. Revenue and profit by category
SELECT category, COUNT(*) AS orders, SUM(revenue) AS revenue, SUM(profit) AS profit
FROM sales GROUP BY category ORDER BY revenue DESC;

-- 3. Revenue by region and city
SELECT region, city, SUM(revenue) AS revenue, SUM(profit) AS profit
FROM sales GROUP BY region, city ORDER BY revenue DESC;

-- 4. Monthly revenue trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(*) AS orders, SUM(revenue) AS revenue, SUM(profit) AS profit
FROM sales GROUP BY month ORDER BY month;

-- 5. Top 10 products by revenue
SELECT product, category, SUM(quantity) AS units_sold,
       SUM(revenue) AS revenue, SUM(profit) AS profit
FROM sales GROUP BY product, category ORDER BY revenue DESC LIMIT 10;

-- 6. Sales by channel and payment method
SELECT channel, payment_method, COUNT(*) AS orders, SUM(revenue) AS revenue
FROM sales GROUP BY channel, payment_method ORDER BY revenue DESC;

-- 7. Discount impact
SELECT discount_pct, COUNT(*) AS orders, AVG(revenue) AS avg_revenue, SUM(profit) AS profit
FROM sales GROUP BY discount_pct ORDER BY discount_pct;
