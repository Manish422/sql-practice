-- ================
-- CALCULATIONS
-- ================

-- DATEADD() FUNCTION

SELECT 
OrderID,
OrderDate,
DATEADD(DAY, -10, OrderDate) as [Ten days before],
DATEADD(year, 2, OrderDate) as [two years later],
DATEADD(MONTH, 3, OrderDate) as [3 months later]
FROM Sales.Orders

-- DATEDIFF() FUNCTION
-- Calculate the age of employees
SELECT
EmployeeID,
BirthDate,
DATEDIFF(year, BirthDate, GETDATE()) Age
From Sales.Employees

-- Find the average shipping duration in days for each month

SELECT
Month(OrderDate) AS orderDAte,
AVG(DATEDIFF(day, OrderDate, ShipDate)) Day2Ship
FROM Sales.Orders
GROUP BY Month(OrderDate)

-- Time Gap Analysis
-- Find the number of days between each order and the previous order

SELECT 
OrderID,
OrderDate CurrentOrderDate,
LAG(OrderDate) OVER (Order by OrderDate) PrevOrderDate,
DATEDIFF(DAY, LAG(OrderDate) OVER (Order by OrderDate), OrderDate) nrOfDays
FROM Sales.Orders









