
--Null Checks


SELECT *
FROM Orders
WHERE
OrderID IS NULL
OR CustomerName IS NULL
OR Sales IS NULL
OR Profit IS NULL;

