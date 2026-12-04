/* Get all orders without matching customers */

SELECT *
FROM customers as c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id  is NULL