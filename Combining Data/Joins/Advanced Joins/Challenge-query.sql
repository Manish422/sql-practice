/* Get all customers along with their orders
	but only for customers who placed an order
	(No INNER JOIN use) */

	SELECT *
	FROM customers as c
	FULL JOIN orders as o
	on c.id = o.customer_id
	WHERE c.id is NOT NULL
	AND
	o.customer_id is NOT NULL;

	SELECT *
	FROM customers as c
	LEFT JOIN orders as o
	on c.id = o.customer_id
	WHERE o.customer_id is NOT NULL