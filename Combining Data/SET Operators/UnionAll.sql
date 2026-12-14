-- Combine the data from employees and customers into one table including duplicates

SELECT
  e.FirstName,
  e.LastName
  FROM Sales.Employees as e
UNION ALL
SELECT 
  c.FirstName,
  c.LastName
  FROM Sales.Customers as c