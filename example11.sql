/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: Calculated fields with CASE statement -- create a new column with the following sales categories

Sales categories:
Baseline Purchase - Between $0.99 and $1.99
Low Purchase - Between $2.00 and $6.99
Target Purchase - Between $7.00 and $15.00
Top Performer - Above $15.00

Also, find how many Top Performers
*/

SELECT 
  InvoiceDate,
  BillingAddress,
  BillingCity,
  total,
  CASE
    WHEN total < 2.00 THEN "Baseline Purchase"
	WHEN total BETWEEN 2.00 and 6.99 THEN "Low Purchase"
	WHEN total BETWEEN 7.00 AND 15.00 THEN "Target Purchase"
	ELSE "Top Performer"
  END AS PurchaseType -- column identifier, results will display whole statement code if empty
FROM Invoice
WHERE PurchaseType = "Top Performer"
ORDER BY BillingCity
