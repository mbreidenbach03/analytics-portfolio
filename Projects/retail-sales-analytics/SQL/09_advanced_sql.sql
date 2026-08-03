\*
File: 09_advanced_analysis.sql

Purpose:
Performs advanced retail sales analysis using common table
expressions (CTEs) and PostgreSQL window functions. The queries
demonstrate product ranking, ranking within categories, running
totals, rolling averages, and month-over-month sales comparisons.
*/


/*---------------------------------------------------------
Query 1: Rank All Products by Total Sales

Business Question:
How does each product rank across the company based on total sales?
---------------------------------------------------------*/

WITH product_sales AS (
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
)
SELECT
    product_key,
    product_name,
    total_sales,
    RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM product_sales
ORDER BY sales_rank;


/*---------------------------------------------------------
Query 2: Rank Products by Sales Within Each Category

Business Question:
How does each product rank by total sales within its category?
---------------------------------------------------------*/

WITH product_sales AS (
    SELECT
        p.category,
        p.product_key,
        p.product_name,
        SUM(od.sales) AS total_sales
    FROM products AS p
    JOIN order_details AS od
        ON p.product_key = od.product_key
    GROUP BY
        p.category,
        p.product_key,
        p.product_name
)
SELECT
    category,
    product_key,
    product_name,
    total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS category_sales_rank
FROM product_sales
ORDER BY
    category,
    category_sales_rank;


/*---------------------------------------------------------
Query 3: Top Three Products by Sales Within Each Category

Business Question:
Which three highest-ranked products generate the most sales
within each category?

Note:
RANK() includes tied products. Therefore, a category may return
more than three rows when products tie at the cutoff rank.
---------------------------------------------------------*/

WITH product_sales AS (
    SELECT
        p.product_key,
        p.product_name,
        p.category,
        SUM(od.sales) AS total_sales
    FROM products AS p
    JOIN order_details AS od
        ON p.product_key = od.product_key
    GROUP BY
        p.product_key,
        p.product_name,
        p.category
),
ranked_products AS (
    SELECT
        ps.product_key,
        ps.product_name,
        ps.category,
        ps.total_sales,
        RANK() OVER (
            PARTITION BY ps.category
            ORDER BY ps.total_sales DESC
        ) AS category_sales_rank
    FROM product_sales AS ps
)
SELECT
    rp.product_key,
    rp.product_name,
    rp.category,
    rp.total_sales,
    rp.category_sales_rank
FROM ranked_products AS rp
WHERE rp.category_sales_rank <= 3
ORDER BY
    rp.category,
    rp.category_sales_rank;


/*---------------------------------------------------------
Query 4: Monthly Sales Compared with the Previous Month

Business Question:
How much did total sales increase or decrease from one month
to the next?
---------------------------------------------------------*/

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS order_month,
        SUM(od.sales) AS monthly_sales
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
),
previous_month_sales AS (
    SELECT
        order_month,
        monthly_sales,
        LAG(monthly_sales) OVER (
            ORDER BY order_month
        ) AS previous_month_sales
    FROM monthly_sales
)
SELECT
    order_month,
    monthly_sales,
    previous_month_sales,
    monthly_sales - previous_month_sales AS monthly_change
FROM previous_month_sales
ORDER BY order_month;


/*---------------------------------------------------------
Query 5: Largest Month-over-Month Sales Increase

Business Question:
Which month experienced the largest increase in sales compared
with the previous month?
---------------------------------------------------------*/

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS order_month,
        SUM(od.sales) AS monthly_sales
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
),
previous_month_sales AS (
    SELECT
        order_month,
        monthly_sales,
        LAG(monthly_sales) OVER (
            ORDER BY order_month
        ) AS previous_month_sales
    FROM monthly_sales
)
SELECT
    order_month,
    monthly_sales,
    previous_month_sales,
    monthly_sales - previous_month_sales AS monthly_change
FROM previous_month_sales
WHERE previous_month_sales IS NOT NULL
ORDER BY monthly_change DESC
LIMIT 1;


/*---------------------------------------------------------
Query 6: Largest Month-over-Month Sales Decrease

Business Question:
Which month experienced the largest decrease in sales compared
with the previous month?
---------------------------------------------------------*/

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS order_month,
        SUM(od.sales) AS monthly_sales
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
),
previous_month_sales AS (
    SELECT
        order_month,
        monthly_sales,
        LAG(monthly_sales) OVER (
            ORDER BY order_month
        ) AS previous_month_sales
    FROM monthly_sales
)
SELECT
    order_month,
    monthly_sales,
    previous_month_sales,
    monthly_sales - previous_month_sales AS monthly_change
FROM previous_month_sales
WHERE previous_month_sales IS NOT NULL
ORDER BY monthly_change ASC
LIMIT 1;


/*---------------------------------------------------------
Query 7: Running Total of Monthly Sales

Business Question:
How have cumulative sales grown over time?
---------------------------------------------------------*/

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS order_month,
        SUM(od.sales) AS monthly_sales
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
)
SELECT
    order_month,
    monthly_sales,
    SUM(monthly_sales) OVER (
        ORDER BY order_month
    ) AS running_total
FROM monthly_sales
ORDER BY order_month;


/*---------------------------------------------------------
Query 8: Three-Month Rolling Average of Sales

Business Question:
What is the three-month rolling average of monthly sales?
---------------------------------------------------------*/

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS order_month,
        SUM(od.sales) AS monthly_sales
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
)
SELECT
    order_month,
    monthly_sales,
    AVG(monthly_sales) OVER (
        ORDER BY order_month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS three_month_rolling_avg
FROM monthly_sales
ORDER BY order_month;