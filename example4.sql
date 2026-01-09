/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: How many invoices do we have that exactly $1.98 or $3.96?
*/

SELECT 
  InvoiceDate, BillingAddress, BillingCity, total
FROM
  Invoice
WHERE
  total IN (1.98, 3.96) -- query for exact match
ORDER  BY InvoiceDate
	

  