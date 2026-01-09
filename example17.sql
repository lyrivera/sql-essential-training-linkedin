/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Playing with aggregate functions. Caltulate all time global sales
*/

SELECT
  SUM(total) as [Total Sales],
  ROUND(AVG(total),2) AS [Average Sales],
  MAX(total) AS [Max Sale],
  MIN(Total) AS [Min sale],
  COUNT(*)  AS [Sales Count] -- the * is used to count the number of rows including rows with NULL values
--   COUNT(total)  AS [Sales Count] -- use field name directly to exclude rows with NULL
From 
  Invoice