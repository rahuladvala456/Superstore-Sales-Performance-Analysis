--min max

SELECT
MIN(OrderDate) AS FirstOrder,
MAX(OrderDate) AS LastOrder
FROM Orders;



SELECT
MIN(Sales) AS MinSales,
MAX(Sales) AS MaxSales,
MIN(Profit) AS MinProfit,
MAX(Profit) AS MaxProfit
FROM Orders;


SELECT DISTINCT Category
FROM Orders;

SELECT DISTINCT SubCategory
FROM Orders;




























