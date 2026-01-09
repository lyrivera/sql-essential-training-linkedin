/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: JOINS more than two tables. What Employees are responsible for the 10 highest individual sales?
*/

SELECT 
   e.FirstName AS [ Employee First Name],
   e.LastName AS [ Employee Last Name],
   e.EmployeeId,
   c.FirstName AS [ Customer First Name],
   c.LastName AS [ Customer Last Name],
   c.SupportRepId,
   i.CustomerId,
   i.total

-- join Invoice and Costumer tables through the CustomerId
FROM 
  Invoice AS i
INNER JOIN
  Customer As c
ON
  i.CustomerId = c.CustomerId
  
-- join Invoice and Costumer to Employee table through the EmployeeId/SupportRepId
INNER JOIN
  Employee AS e
ON
  c.SupportRepId = e.EmployeeId
ORDER BY i.total DESC
Limit 10