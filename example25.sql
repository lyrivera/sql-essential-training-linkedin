/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: subqueries w/o aggregate functions. Find all invoices after a given invoice date
*/

SELECT
  InvoiceDate,
  BillingAddress,
  BillingCity
FROM
  Invoice

WHERE
  InvoiceDate >
-- subquery to find specific date to compare to
(SELECT    
  InvoiceDate
FROM Invoice
Where
  InvoiceId = 251)