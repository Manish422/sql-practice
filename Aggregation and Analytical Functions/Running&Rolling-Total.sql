-- ===============================
-- RUNNING TOTAL & ROLLING TOTAL
-- ===============================

-- Calculate moving average of sales for each product over time
-- Calculate moving average of sales for each product over time including only the next order

SELECT
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID) AvgByProduct,
	-- Running Total
	AVG(Sales) OVER(PARTITION BY ProductID Order BY OrderDate) MovingAvg,
	-- Rolling Total
	AVG(Sales) OVER(PARTITION BY ProductID Order BY OrderDate
		ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) RollingAVG
FROM Sales.Orders