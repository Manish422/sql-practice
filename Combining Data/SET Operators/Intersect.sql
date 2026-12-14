-- EXCEPT OPERATOR
/* Find the Employees who are also customers */

SELECT
  e.FirstName,
  e.LastName
  FROM Sales.Employees as e
Intersect
SELECT 
  c.FirstName,
  c.LastName
  FROM Sales.Customers as c