/*
File: 02_create_orders.sql

Purpose:
Creates the orders table for the normalized retail sales database.
Each order references a valid customer and includes order, shipping,
and location information.
*/

CREATE TABLE orders (
    order_id VARCHAR(20) NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,

    ship_mode VARCHAR(20) NOT NULL
        CHECK (
            ship_mode IN (
                'First Class',
                'Same Day',
                'Second Class',
                'Standard Class'
            )
        ),

    country VARCHAR(30) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(30) NOT NULL,

    region VARCHAR(15) NOT NULL
        CHECK (
            region IN (
                'Central',
                'East',
                'South',
                'West'
            )
        ),

    postal_code VARCHAR(15) NOT NULL,

    PRIMARY KEY (order_id),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT chk_orders_ship_date
        CHECK (ship_date >= order_date)
);