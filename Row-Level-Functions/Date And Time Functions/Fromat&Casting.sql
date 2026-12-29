-- ===========================
-- FORMAT AND CASTING
-- ===========================

-- FORMAT() FUNCTION

SELECT
OrderID,
CreationTime,
FORMAT(CreationTime, 'MM-dd-yyyy') USA_Fromat,
FORMAT(CreationTime, 'dd') dd,
FORMAT(CreationTime, 'ddd') ddd,
FORMAT(CreationTime, 'dddd') dddd,
FORMAT(CreationTime, 'MM') MM,
FORMAT(CreationTime, 'MMM') MMM,
FORMAT(CreationTime, 'MMMM') MMMM
FROM Sales.Orders

/* Show CreationTime using the following format:
Day Wed Jan Q1 2025 12:34:56 PM */

SELECT
OrderID,
CreationTime,
'Day ' + FORMAT(CreationTime, 'ddd MMM') +
' Q'+ DATENAME(quarter,CreationTime)+ ' '+
FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS customFormat
FROM Sales.Orders

-- Quick Aggregations using FORMAT()

SELECT 
FORMAT(OrderDate, 'MMM yy') OrderDate,
COUNT(*)
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yy')

-- CASTING

-- CONVERT() FUNCTION

SELECT
CONVERT(int, '123') as [String to Int Convert],
CONVERT(date, '2025-08-25') as [String to date Convert],
CreationTime,
CONVERT(DATE, CreationTime) AS [DateTime to Date Convert]
FROM Sales.Orders

SELECT
CONVERT(DATE, CreationTime) AS [DateTime to Date convert],
CONVERT(VARCHAR, CreationTime, 32) AS [USA std. Style:32],
CONVERT(VARCHAR, CreationTime, 34) AS [EURO std. Style:34]
FROM Sales.Orders

-- CAST() FUNCTION

SELECT
CAST('123' AS INT) AS [Str to int],
CAST(123 AS VARCHAR) AS [int to str],
CAST('2025-08-20' AS DATETIME2) AS [string to DateTime],
CreationTime,
CAST(CreationTime AS DATE) AS [DateTime to Date]
FROM Sales.Orders


