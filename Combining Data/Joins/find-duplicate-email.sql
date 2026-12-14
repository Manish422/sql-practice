-- Write a solution to report all the duplicate emails.
-- Link: https://leetcode.com/problems/duplicate-emails/
-- Group BY


Select
email
from Person
Group BY email
Having count(email) > 1