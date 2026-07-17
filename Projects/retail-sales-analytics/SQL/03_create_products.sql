CREATE TABLE products (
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
	PRIMARY KEY (product_id)
);