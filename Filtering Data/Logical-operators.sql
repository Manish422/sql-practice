- ======================
-- LOGICAL OPERATORS
- ======================

-- AND LOGICAL OPERATOR
/* retrieve all customers who are from the USA AND have a score greater than 500 */

SELECT *
FROM customers
WHERE country = 'USA' AND score > 500

/* retrieve all customers who are from the Germany AND have a score less than 500 */
SELECT *
FROM customers
WHERE country = 'Germany' AND score < 500

-- OR LOGICAL OPERATOR
/* retrieve all customers who are from the USA OR have a score greater than 500 */

SELECT *
FROM customers
WHERE country = 'USA' OR score > 500

/* retrieve all customers who are from the Germany OR have a score less than 400 but greater than 0 */

SELECT *
FROM customers
WHERE country = 'Germany' OR score < 400 AND score > 0

-- NOT LOGICAL OPERATOR
/*retrieve all customers  with a score not less than 500 */

SELECT *
FROM customers
WHERE NOT score < 500

/*retrieve all customers  with a score not from USA */

SELECT *
FROM customers
WHERE NOT country = 'USA'