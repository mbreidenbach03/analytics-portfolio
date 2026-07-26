/*
File: 04_create_order_details.sql

Purpose:
Creates the order_details fact table for the normalized retail
sales database. Each record represents a single line item within
an order and references valid orders and products while enforcing
business rules through foreign key and check constraints.
*/

CREATE TABLE order_details (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    product_key INT NOT NULL,
    sales DECIMAL(12,2) NOT NULL,
    quantity INT NOT NULL,
    discount DECIMAL(4,2) NOT NULL,
    profit DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_order_details_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_order_details_product
        FOREIGN KEY (product_key)
        REFERENCES products(product_key),

    CONSTRAINT chk_order_details_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_order_details_sales
        CHECK (sales >= 0),

    CONSTRAINT chk_order_details_discount
        CHECK (discount BETWEEN 0 AND 1)
);