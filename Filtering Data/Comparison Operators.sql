- ======================
-- COMPARISON OPERATORS 
- ======================

-- '=' Checks if two values are equal

/* Retrieve all customers from Germany */

SELECT * 
FROM customers
WHERE country = 'Germany'

-- '<> !=' Checks if two values are not equal

/* Retrieve all customers who are not from Germany */

SELECT *
FROM customers
WHERE country <> 'Germany'

-- '>' Greater operator: Checks if a value is greater than another value

/* Retrieve all customers with scores greater than 500 */

SELECT *
FROM customers
WHERE score > 500

-- '>=' Greater operator: Checks if a value is greater than or equal to another value

/* Retrieve all customers with scores of 500 or more */

SELECT *
FROM customers
WHERE score >= 500

-- '<' Lesser operator: Checks if a value is less than another value

/* Retrieve all customers with scores less than 500  */

SELECT *
FROM customers
WHERE score < 500

-- '<' Lesser operator: Checks if a value is less than or equal to another value

/* Retrieve all customers with scores less than or equal to 500  */

SELECT *
FROM customers
WHERE score <= 500