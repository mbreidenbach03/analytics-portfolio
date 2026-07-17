CREATE TABLE customers (
	customer_id VARCHAR(20) NOT NULL,
	customer_name VARCHAR(80) NOT NULL,
	segment VARCHAR(20) 
		NOT NULL
		CHECK (segment IN ('Consumer', 'Home Office', 'Corporate')),
	PRIMARY KEY (customer_id)
);