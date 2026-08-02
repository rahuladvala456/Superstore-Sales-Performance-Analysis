
--Checking nulls 

SELECT COUNT(*) AS TotalRecords
FROM vwSales
GROUP BY OrderID
HAVING COUNT(*) > 1


SELECT
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS SalesNulls,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS ProfitNulls
FROM vwSales;


GROUP BY OrderID
HAVING COUNT(*) > 1

--check daterange

SELECT
MIN(OrderDate),
MAX(OrderDate)
FROM vwSales;

SELECT
SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS SalesNulls,
SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS ProfitNulls,
SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS QuantityNulls,
SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END) AS DiscountNulls,
SUM(CASE WHEN CustomerName IS NULL THEN 1 ELSE 0 END) AS CustomerNulls,
SUM(CASE WHEN ProductName IS NULL THEN 1 ELSE 0 END) AS ProductNulls,
SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS DateNulls
FROM vwSales;


SELECT
MIN(OrderDate) AS FirstOrder,
MAX(OrderDate) AS LastOrder
FROM vwSales;

SELECT *
FROM vwSales
WHERE Sales < 0
   OR Profit < 0
   OR Quantity < 0;


   SELECT *
FROM vwReturns;
















