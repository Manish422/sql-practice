- ============================
-- TOP BASICS
- ============================


-- Retrieve only 3 customers
SELECT TOP 2 *
From customers
Order By score ASC

-- Get the two most recent orders

SELECT top 2 * 
from orders
Order BY order_date DESC