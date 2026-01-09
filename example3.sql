/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: How many invoices between $1.98 and $5.00?
*/

SELECT 
  InvoiceDate, BillingAddress, BillingCity, total
FROM
  Invoice
WHERE
  total BETWEEN 1.98 AND 5
ORDER  BY InvoiceDate
	

  