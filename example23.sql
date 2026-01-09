/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Subqueries | Select data from all invoices that are less than the global average
*/

SELECT
  InvoiceDate,
  BillingAddress,
  BillingCity,
  total
FROM 
   Invoice
WHERE
  total < ( SELECT AVG(total) FROM Invoice ) -- nested subquery to compute glogal average
ORDER BY
  total DESC
