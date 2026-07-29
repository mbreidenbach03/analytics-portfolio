/*=========================================================
Business Analysis Queries
Retail Sales Analytics Project
=========================================================*/


/*---------------------------------------------------------
Query 1: Total Sales by Region
Business Question:
Which regions generate the highest total sales?
---------------------------------------------------------*/

SELECT
    o.region,
    SUM(od.sales) AS total_sales
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.region
ORDER BY total_sales DESC;


/*---------------------------------------------------------
Query 2: Total Sales by Category
Business Question:
Which product categories generate the highest total sales?
---------------------------------------------------------*/

SELECT
    p.category,
    SUM(od.sales) AS total_sales
FROM products AS p
JOIN order_details AS od
    ON p.product_key = od.product_key
GROUP BY p.category
ORDER BY total_sales DESC;


/*---------------------------------------------------------
Query 3: Total Sales and Profit by Subcategory
Business Question:
Which product subcategories generate the most sales
and profit?
---------------------------------------------------------*/

SELECT
    p.sub_category,
    SUM(od.sales) AS total_sales,
    SUM(od.profit) AS total_profit
FROM order_details AS od
JOIN products AS p
    ON od.product_key = p.product_key
GROUP BY p.sub_category
ORDER BY total_profit DESC;


/*---------------------------------------------------------
Query 4: Top 10 Products by Sales
Business Question:
Which products generate the highest total sales?
---------------------------------------------------------*/

SELECT
    p.product_key,
    p.product_name,
    SUM(od.sales) AS total_sales
FROM products AS p
JOIN order_details AS od
    ON p.product_key = od.product_key
GROUP BY
    p.product_key,
    p.product_name
ORDER BY total_sales DESC
LIMIT 10;


/*---------------------------------------------------------
Query 5: Top 10 Products by Profit
Business Question:
Which products generate the highest total profit?
---------------------------------------------------------*/

SELECT
    p.product_key,
    p.product_name,
    SUM(od.profit) AS total_profit
FROM products AS p
JOIN order_details AS od
    ON p.product_key = od.product_key
GROUP BY
    p.product_key,
    p.product_name
ORDER BY total_profit DESC
LIMIT 10;


/*---------------------------------------------------------
Query 6: Top 10 Customers by Sales
Business Question:
Which customers generate the highest total sales?
---------------------------------------------------------*/

SELECT
    c.customer_id,
    c.customer_name,
    SUM(od.sales) AS total_sales
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_sales DESC
LIMIT 10;


/*---------------------------------------------------------
Query 7: Average Order Value by Customer
Business Question:
What is the average order value for each customer?
---------------------------------------------------------*/

SELECT
    c.customer_id,
    c.customer_name,
    AVG(ot.order_total) AS customer_avg
FROM (
    SELECT
        o.order_id,
        o.customer_id,
        SUM(od.sales) AS order_total
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY
        o.order_id,
        o.customer_id
) AS ot
JOIN customers AS c
    ON ot.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY customer_avg DESC;


/*---------------------------------------------------------
Query 8: Sales by State
Business Question:
Which states generate the highest total sales?
---------------------------------------------------------*/

SELECT
    o.state,
    SUM(od.sales) AS total_sales
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.state
ORDER BY total_sales DESC;


/*---------------------------------------------------------
Query 9: Profit by State
Business Question:
Which states generate the highest total profit?
---------------------------------------------------------*/

SELECT
    o.state,
    SUM(od.profit) AS total_profit
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.state
ORDER BY total_profit DESC;


/*---------------------------------------------------------
Query 10: Monthly Sales Trend
Business Question:
How do monthly sales trends change over time?
---------------------------------------------------------*/

SELECT
    DATE_TRUNC('month', o.order_date) AS order_month,
    SUM(od.sales) AS total_sales
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;


/*---------------------------------------------------------
Query 11: Monthly Profit Trend
Business Question:
How does total profit change month by month?
---------------------------------------------------------*/

SELECT
    DATE_TRUNC('month', o.order_date) AS order_month,
    SUM(od.profit) AS total_profit
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;


/*---------------------------------------------------------
Query 12: Profit Margin by Category
Business Question:
Which product categories have the highest profit margins?
---------------------------------------------------------*/

SELECT
    p.category,
    SUM(od.sales) AS total_sales,
    SUM(od.profit) AS total_profit,
    (SUM(od.profit) / SUM(od.sales)) * 100 AS profit_margin
FROM products AS p
JOIN order_details AS od
    ON p.product_key = od.product_key
GROUP BY p.category
ORDER BY profit_margin DESC;