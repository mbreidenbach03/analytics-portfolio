

-- 1. What are the total sales, total profit, and total quantity sold for each region
SELECT 
	o.region,
	SUM(od.sales) AS total_sales,
	SUM(od.profit) AS total_profit,
	SUM(od.quantity) AS total_quantity
FROM order_details AS od
JOIN orders AS o
	ON od.order_id = o.order_id
GROUP BY o.region
ORDER BY total_sales DESC;

-- 2. Which product categories generate the most sales and profit
-- ranked from highest to lowest progit
SELECT 
	p.category,
	SUM(od.sales) AS total_sales,
	SUM(od.profit) AS total_profit
FROM order_details AS od
JOIN products AS p
	ON od.product_key = p.product_key
GROUP BY p.category
ORDER BY total_profit DESC;

