/* Get all customers along with their orders,
	including orders without matching customers. */

	SELECT 
		c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM customers AS c
	RIGHT JOIN Orders AS o
	On c.id = o.customer_id