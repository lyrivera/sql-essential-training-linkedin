/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Playing Date functions. Caltulate the ages of all Employees based on their DOB
*/

SELECT
  LastName,
  FirstName,
  BirthDate,
  strftime("%Y-%m-%d",BirthDate) AS [Birthdate without time], -- strftime simply changes the format of a date
  strftime("%Y-%m-%d","now") - strftime("%Y-%m-%d",BirthDate) AS Age -- the string literal "now" argument returnsthe current date and time in specified format 
From
  Employee