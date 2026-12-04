/* Get all customers and all orders,
	even if there is no match */

	SELECT 
		c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM customers AS c
	FULL JOIN Orders AS o
	On c.id = o.customer_id