/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Solution to Code challenge: Analyzing costumer support interactions
*/
SELECT
  c.FirstName as CustomerFirstName,
  c.LastName as CustomerLastName,
  e.FIRSTNAME as SupportRepFirstName,
  e.LASTNAME as SupportRepLastName
FROM Customer AS c
INNER JOIN Employee as e
ON c.SUPPORTREPID = e.EMPLOYEEID
ORDER BY e.LASTNAME