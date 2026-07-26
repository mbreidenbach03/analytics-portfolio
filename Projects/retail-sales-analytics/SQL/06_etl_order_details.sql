/*
File: 06_etl_order_details.sql

Purpose:
Loads order detail records from the staging table into the normalized
order_details fact table. Product IDs and product names are matched
to the products table so each record receives the correct surrogate
product_key.
*/

INSERT INTO order_details (
    row_id,
    order_id,
    product_key,
    sales,
    quantity,
    discount,
    profit
)
SELECT
    ods.row_id,
    ods.order_id,
    p.product_key,
    ods.sales,
    ods.quantity,
    ods.discount,
    ods.profit
FROM order_details_staging AS ods
JOIN products AS p
    ON ods.product_id = p.product_id
   AND ods.product_name = p.product_name;