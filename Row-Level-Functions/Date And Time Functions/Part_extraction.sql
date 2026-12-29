-- ===========================
-- PART EXTRACTION
-- ===========================

-- DAY, MONTH, YEAR Function

SELECT
OrderID,
CreationTime,
YEAR(CreationTime) Year,
MONTH(CreationTime) Month,
DAY(CreationTime) DAY
FROM Sales.Orders

-- DATEPART() FUNCTION

SELECT
OrderID,
CreationTime,
DATEPART(year, CreationTime) Year_dp,
DATEPART(month, CreationTime) Month_dp,
DATEPART(DAY, CreationTime) Day_dp,
DATEPART(week, CreationTime) week_dp,
DATEPART(QUARTER, CreationTime) Quarter_dp,
YEAR(CreationTime) Year,
MONTH(CreationTime) Month,
DAY(CreationTime) DAY
FROM Sales.Orders

-- DATENAME() FUNCTION

SELECT
OrderID,
CreationTime,
DATENAME(MONTH, CreationTime) Month_dn,
DATENAME(WEEKDAY, CreationTime) WeekDay_dn,
YEAR(CreationTime) Year,
MONTH(CreationTime) Month,
DAY(CreationTime) DAY
FROM Sales.Orders

-- DATETRUNC() FUNCTION

SELECT
OrderID,
CreationTime,
-- DATETRUNC Examples
DATETRUNC(YEAR, CreationTime) year_dt,
DATETRUNC(MONTH, CreationTime) Month_dt,
DATETRUNC(day, CreationTime) Day_dt,
DATETRUNC(minute, CreationTime) Minute_dt,
YEAR(CreationTime) Year,
MONTH(CreationTime) Month,
DAY(CreationTime) DAY
FROM Sales.Orders

-- EXAMPLE

SELECT
CreationTime,
COUNT(*)
FROM Sales.Orders
GROUP BY CreationTime

/* Here we can see as the range of our creationtime data is upto seconds 
	so it will not show more than 1 order as no two orders have same seconds */

-- FIX

SELECT
DATETRUNC(MONTH, CreationTime) as Creation,
COUNT(*) as order_nos
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH, CreationTime)

-- EOMONTH() FUNCTION

SELECT
OrderID,
CreationTime,
EOMONTH(Creationtime) EndOfMonth
FROM Sales.Orders

-- USE CASES

-- How many orders were placed each year?

SELECT
YEAR(OrderDate) AS Order_year,
Count(*) NrofOrders
FROM Sales.Orders
GROUP BY YEAR(OrderDate)

-- How many orders were placed each month?

SELECT
DATENAME(Month, OrderDate) AS Order_month,
Count(*) NrofOrders
FROM Sales.Orders
GROUP BY DATENAME(Month, OrderDate)
ORDER BY DATENAME(Month, OrderDate) ASC

-- Filtering Data

-- Show all orders that were placed during the month of Feburary

SELECT
*
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2