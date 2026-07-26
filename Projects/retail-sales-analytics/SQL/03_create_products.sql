/*
File: 03_create_products.sql

Purpose:
Creates the products dimension table. A surrogate key is used
because the source data contains duplicate product IDs for
different product names.
*/


CREATE TABLE products (
    product_key INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    category VARCHAR(20) NOT NULL
        CHECK (
            category IN (
                'Furniture',
                'Office Supplies',
                'Technology'
            )
        ),
    sub_category VARCHAR(30) NOT NULL,
    product_name TEXT NOT NULL,

    CONSTRAINT uq_products_source
        UNIQUE (product_id, product_name)
);