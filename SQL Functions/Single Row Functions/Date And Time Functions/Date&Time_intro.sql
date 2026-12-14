-- =========================================
-- SQL FUNCTIONS - DATE AND TIME FUNCTIONS
-- =========================================

-- QUERY DATE AND TIME COLUMNS

SELECT
OrderID,
OrderDate,
ShipDate,
CreationTime
FROM Sales.Orders

-- VALUES
-- Date column from a table

SELECT
OrderID,
OrderDate,
ShipDate
FROM Sales.Orders

SELECT
OrderID,
CreationTime
FROM Sales.Orders

-- Hard Coded String Value

SELECT
OrderID,
CreationTime,
'2025-08-20' HardCoded
FROM Sales.Orders

-- USING GETDATE() Function
/* Returns the current date and time at the moment
	when the query is executed */

SELECT
	OrderID,
	CreationTime,
	'2025-08-20' HardCoded,
	GETDATE()
FROM Sales.Orders


------------------------------------------------------------------------------------------------------------




-- FUNCTIONS COMPARISON

 

