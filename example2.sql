/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: Costumers who purchasd two songs at $0.99 each (total = 1.98)
*/

SELECT 
  InvoiceDate, BillingAddress, BillingCity, total
FROM
  Invoice
WHERE
  total = 1.98
ORDER  BY InvoiceDate
	

  