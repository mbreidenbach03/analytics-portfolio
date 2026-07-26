/*
File: 05_create_order_details_staging.sql

Purpose:
Creates a temporary staging table used during the ETL process.
The staging table stores raw order detail records imported from
the source CSV before product identifiers are matched to the
products table and converted into surrogate product keys for the
normalized order_details table.
*/

CREATE TABLE order_details_staging (
    row_id INT,
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    product_name TEXT,
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(4,2),
    profit DECIMAL(12,2)
);