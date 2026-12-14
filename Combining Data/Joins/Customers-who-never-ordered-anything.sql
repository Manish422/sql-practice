-- Write a solution to find all customers who never order anything
-- Link: https://leetcode.com/problems/customers-who-never-order/description/
-- LEFT ANTI JOIN


SELECT 
c.name as Customers
FROM Customers as c
LEFT JOIN Orders as o
on c.id = o.customerid
Where o.id is NULL