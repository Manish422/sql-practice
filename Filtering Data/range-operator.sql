/* RANGE OPERATOR */

-- Retrieve all customers whose score falls in the range between 100 and 500

SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500

/* retrieve all customers who are from the Germany OR have a score less than 400 but greater than 0 */

SELECT *
FROM customers
WHERE country = 'Germany' OR score < 400 AND score > 0