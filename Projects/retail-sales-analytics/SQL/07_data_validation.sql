/*
File: 07_data_validation.sql

Purpose:
Validates the loaded retail sales data by checking row counts,
uniqueness, and referential integrity across the normalized tables.
*/

-- 1. Compare staging and final row counts
SELECT
    (SELECT COUNT(*) FROM order_details_staging) AS staging_rows,
    (SELECT COUNT(*) FROM order_details) AS normalized_rows;

-- 2. Check uniqueness of row_id
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids
FROM order_details;

-- 3. Confirm expected order and product counts
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_key) AS unique_products
FROM order_details;

-- 4. Check for missing foreign-key relationships
SELECT COUNT(*) AS missing_orders
FROM order_details AS od
LEFT JOIN orders AS o
    ON od.order_id = o.order_ID
WHERE o.order_id IS NULL;

-- 5. Check for missing products
SELECT COUNT(*) AS missing_products
FROM order_details AS od
LEFT JOIN products AS p
    ON od.product_key = p.product_key
WHERE p.product_key IS NULL
;