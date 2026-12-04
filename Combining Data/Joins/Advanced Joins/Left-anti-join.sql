/* Get all the customers who haven't placed any order */

SELECT *
FROM customers as c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id  is NULL

/* Get all orders without matching customers */

SELECT *
FROM orders AS o
LEFT JOIN customers as c
ON c.id = o.customer_id
WHERE c.id  is NULL