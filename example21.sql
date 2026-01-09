/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION1: Grouping in SQL | What are the average invoice totals greater than $5.00 for cities starting with B?
*/

SELECT
  BillingCity,
  ROUND(AVG(total),2) AS Average
FROM
  Invoice
WHERE
  BillingCity LIKE 'B%' -- get all cities with B first and then group
GROUP BY
  BillingCity
HAVING
  AVG(total) > 5.00
ORDER BY
  BillingCity
 