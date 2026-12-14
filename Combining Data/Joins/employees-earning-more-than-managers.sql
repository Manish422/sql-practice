-- Problem : Employees Earning More Than Their Managers
-- Link : https://leetcode.com/problems/employees-earning-more-than-their-managers/
-- Topic: Self-Join



SELECT 
e.name as Employee
FROM Employee as e
JOIN Employee as m
On e.managerId = m.id
Where e.salary > m.salary