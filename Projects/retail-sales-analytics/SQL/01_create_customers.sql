/*
File: 01_create_customers.sql

Purpose:
Creates the customers dimension table for the normalized retail
sales database. Stores one record per customer along with the
customer's market segment.
*/

CREATE TABLE customers (
	customer_id VARCHAR(20) NOT NULL,
	customer_name VARCHAR(80) NOT NULL,
	segment VARCHAR(20) 
		NOT NULL
		CHECK (segment IN ('Consumer', 'Home Office', 'Corporate')),
	PRIMARY KEY (customer_id)
);