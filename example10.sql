/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: Get all invoices who's total is > 1.98 from any city whose name starts with P or D
*/


SELECT InvoiceDate, BillingAddress, BillingCity, total
FROM Invoice

WHERE total > 1.98 AND (BillingCity LIKE 'P%' OR BillingCity LIKE 'D%') -- parenthesis is important here
ORDER BY InvoiceDate
