/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: solution to coding challenge: Customer Postal Code transformation
*/

SELECT
 FirstName || ' ' || LastName AS CustomerFullName,
 SUBSTR(POSTALCODE,1,5) as StandardizedPostalCode
FROM Customer
WHERE
  Country = 'USA'
ORDER By CustomerFullName