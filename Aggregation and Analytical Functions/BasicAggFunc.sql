-- =============================
-- BASIC AGGREGATE FUNCTIONS
-- =============================

-- Find the total number of Orders

	SELECT
	COUNT(*) AS Total_no_orders
	FROM orders

-- Find the total sales of all orders

	SELECT
	COUNT(*) AS Total_no_orders,
	SUM(sales) AS Total_sales
	FROM orders

-- Find the average sales of all orders

	SELECT
	COUNT(*) AS Total_no_orders,
	SUM(sales) AS Total_sales,
	AVG(sales) AS avg_sales
	FROM orders

-- Find the highest sales of all orders

	SELECT
	COUNT(*) AS Total_no_orders,
	SUM(sales) AS Total_sales,
	AVG(sales) AS avg_sales,
	MAX(sales) AS highest_sales
	FROM orders

-- Find the lowest sales of all orders

	SELECT
	customer_id,
	COUNT(*) AS Total_no_orders,
	SUM(sales) AS Total_sales,
	AVG(sales) AS avg_sales,
	MAX(sales) AS highest_sales,
	MIN(sales) AS Lowest_sales
	FROM orders
	Group BY customer_id