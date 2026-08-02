--SHOW EACH REGIONAL MANAGER PERFORMANCE


SELECT
s.Region,
p.[Regional Manager],
SUM(s.Sales) AS TotalSales,
SUM(s.Profit) AS TotalProfit,
COUNT(DISTINCT r.Order_ID) AS ReturnedOrders
FROM vwPeople p
INNER JOIN vwSales s
ON p.Region = s.Region
INNER JOIN vwReturns r
ON s.OrderID = r.Order_ID
GROUP BY s.Region,
p.[Regional Manager]
ORDER BY TotalSales DESC


SELECT * 
FROM vwPeople





