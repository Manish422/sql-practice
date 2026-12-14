-- Find customers who are not employees at the same time

SELECT
  e.FirstName,
  e.LastName
  FROM Sales.Employees as e
EXCEPT
SELECT 
  c.FirstName,
  c.LastName
  FROM Sales.Customers as c

  -- Find employees who are not customers at the same time

SELECT 
  FirstName,
  LastName
  FROM Sales.Customers
EXCEPT
SELECT
  FirstName,
  LastName
  FROM Sales.Employees