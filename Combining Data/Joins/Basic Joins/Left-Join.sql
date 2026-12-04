 /* Get all customers along with their orders,
	including those without orders */

	SELECT 
		c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM customers AS c
	LEFT JOIN orders AS o
	ON c.id = o.customer_id

	/* Get all the customers along with their orders,
		including orders without matching customers */

		SELECT 
		o.order_id,
		o.sales,
		c.id,
		c.first_name
	FROM orders AS o
	LEFT JOIN customers as c
	On o.customer_id = c.id