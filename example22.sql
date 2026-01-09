/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION1: Grouping in by more than one field | What are the average invoice totals by billing country and City
*/

SELECT
  BillingCountry,
  BillingCity,
  ROUND(AVG(total),2) AS Average
FROM
  Invoice
GROUP BY
  BillingCountry,
  BillingCity
ORDER BY
  BillingCountry
 