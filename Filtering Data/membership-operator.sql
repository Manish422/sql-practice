/* Membership Operator */

-- Retrieve all customers from either Germany or USA

SELECT *
FROM customers
WHERE country = 'Germany' OR country = 'USA'

-- Using IN operator

SELECT *
FROM customers
WHERE country IN ( 'Germany', 'USA')

-- Using NOT IN Operator

SELECT *
FROM customers
WHERE country NOT IN ( 'Germany', 'USA')

