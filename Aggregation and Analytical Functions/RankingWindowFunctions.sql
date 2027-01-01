-- ==========================
-- Ranking Window Functions
-- ==========================

-- ==================================
-- Interger Based Ranking Functions
-- ==================================

-- =======================
-- ROW_NUMBER() FUNCTION
-- =======================

-- Rank the orders based on their sales from highest to lowest

	SELECT
		OrderID,
		ProductID,
		Sales,
		ROW_NUMBER() OVER(ORDER BY Sales Desc) SalesRank_Row
	FROM Sales.Orders

-- ====================
-- ROW_NUMBER USE CASE
-- ====================

-- 1. Top-N Analysis

--  Find the top highest sales for each product

		SELECT
		*
		FROM(
		SELECT
			OrderID,
			ProductID,
			Sales,
			ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) Highestsales
		FROM Sales.Orders
		) t WHERE Highestsales = 1

-- 2. Bottom-N Analysis

--	Find the lowest 2 customers based on their total sales
		
		SELECT
		*
		FROM
		(
		  SELECT
			CustomerID,
			SUM(Sales) TotalSales,
			ROW_NUMBER() OVER(ORDER BY SUM(Sales)) RankCustomers
		  FROM Sales.Orders
		  GROUP BY CustomerID
		) t WHERE RankCustomers <= 2

-- 3. Generate Unique IDs

--  Assign unique IDs to the rows of the 'OrdersArchive' table
	 
		SELECT
		ROW_NUMBER() OVER(ORDER BY OrderID, OrderDate) UniqueID,
		*
		FROM Sales.OrdersArchive

-- 4. Identify Duplicate and Delete Duplicates

--   Identify duplicate rows in the table 'Orders Archive'
--   Return a clean result without any duplicates

		SELECT * FROM 
		(
			SELECT
			ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
			*
			FROM Sales.OrdersArchive
		)t WHERE rn = 1


-- =======================
-- RANK() FUNCTION
-- =======================

-- Rank the orders based on their sales from highest to lowest

	SELECT
		OrderID,
		ProductID,
		Sales,
		RANK() OVER(ORDER BY Sales Desc) SalesRank_Rank
	FROM Sales.Orders

-- =======================
-- DENSE_RANK() FUNCTION
-- =======================

-- Rank the orders based on their sales from highest to lowest

	SELECT
		OrderID,
		ProductID,
		Sales,
		DENSE_RANK() OVER(ORDER BY Sales Desc) SalesRank_DenseRank
	FROM Sales.Orders

-- ===============
-- Comparison
-- ===============

   SELECT
		OrderID,
		ProductID,
		Sales,
		ROW_NUMBER() OVER(ORDER BY Sales Desc) SalesRank_Row,
		RANK() OVER(ORDER BY Sales Desc) SalesRank_Rank,
		DENSE_RANK() OVER(ORDER BY Sales Desc) SalesRank_DenseRank
	FROM Sales.Orders

-- =================
-- NTILE() FUNCTION
-- =================

	SELECT
	OrderID,
	Sales,
	NTILE(1) OVER( ORDER BY Sales DESC) OneBucket,
	NTILE(2) OVER( ORDER BY Sales DESC) TwoBucket,
	NTILE(3) OVER( ORDER BY Sales DESC) ThreeBucket,
	NTILE(4) OVER( ORDER BY Sales DESC) FourBucket,
	NTILE(5) OVER( ORDER BY Sales DESC) FiveBucket
	FROM Sales.Orders

-- ===========
-- USE CASES
-- ===========

-- 1. DATA SEGMENTATION as a DATA ANALYST

-- Segment all orders into 3 categories: High, Medium and Low sales
	
	SELECT
	*,
	CASE WHEN Buckets = 1 THEN 'High'
	     WHEN Buckets = 2 THEN 'Medium'
		 WHEN Buckets = 3 THEN 'Low'
	END SalesSegmentations
	FROM (
			SELECT
			OrderID,
			Sales,
			NTILE(3) OVER ( ORDER BY Sales DESC) Buckets
			FROM Sales.Orders
		) t

-- 2. Equalizing Load as a DATA ENGINEER

-- In order to export the data, divide the orders into 2 groups

	SELECT
	NTILE(4) OVER( ORDER BY OrderID) buckets,
	*
	From Sales.Orders


-- ===================================
-- Percentage based Ranking Functions
-- ===================================

-- ======================================
-- CUME_DIST() & PERCENT_RANK() Function 
-- ======================================

-- Find the products that fall within the highest 40% of the prices

	SELECT 
	*,
	CONCAT(DistRank * 100, '%')AS DistRankPercentage
	FROM (
			SELECT
				Product,
				Price,
				-- CUME_DIST()
				CUME_DIST() OVER (ORDER BY Price DESC) DistRank,
				-- Percent_rank()
				PERCENT_RANK() OVER (ORDER BY Price DESC) PercentRank
			FROM Sales.Products
		 )t
	WHERE DistRank <= 0.4