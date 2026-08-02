--find all top 10 customers by sales,profit
--find all top 10 Products by sales,profit
--Joins , INNER JOIN,LEFT JOIN


--Top 10 Customers By Sales

SELECT TOP 10
CustomerName,
SUM(Sales) as TotalSales
FROM vwSales
GROUP  BY CustomerName
ORDER BY TotalSales DESC


-- Top 10 Customers by profit

SELECT TOP 10
CustomerName,
SUM(Profit) as TotalProfit
From vwSales
Group by CustomerName
ORDER BY TotalProfit DESC

--TOP 10 PRODUCTS BY SALES
SELECT TOP 10
ProductName,
SUM(Sales) as TotalSales
FROM vwSales
GROUP BY ProductName
ORDER BY TotalSales DESC

--TOP 10 Products by profit

SELECT TOP 10 
ProductName,
SUM(Profit) as TotalProfit
FROM vwSales
GROUP  BY ProductName
ORDER BY TotalProfit DESC
 
 -- which product categories generate the highest sales and profit
  SELECT 
  Category,
  SUM(Sales) as TotalSales,
  SUM(Profit) as TotalProfit
  FROM vwSales
  GROUP BY Category
 ORDER BY TotalSales DESC,
TotalProfit DESC

--joins
--How many orders were returned
SELECT 
OrderID,
CustomerName,
ProductName,
Profit,
Returned
Sales
FROM vwSales s
INNER JOIN vwReturns r
ON s.OrderID = r.Order_ID;


--how many Sales came from returned Orders

SELECT 
SUM(Sales) as TotalSales
FROM vwSales s
INNER JOIN vwReturns r
ON s.OrderID = r.Order_ID;

--Which region has the highest number of returned orders

SELECT
Region,
COUNT(*) Returned 
FROM vwSales s 
INNER JOIN vwReturns r
ON s.OrderID = r.Order_ID
GROUP BY Region
ORDER BY Returned DESC

--Return Rate by Region
SELECT 
Region,
COUNT(DISTINCT s.OrderID) as TotalOrders,
COUNT(DISTINCT r.Order_ID) as ReturnedOrders,
CAST(
ROUND (COUNT(DISTINCT r.Order_ID) * 100.0
/COUNT(DISTINCT s.OrderID) ,2
) AS DECIMAL(5,2)
) AS ReturnRate
FROM vwSales s
LEFT JOIN vwReturns r
ON s.OrderID = r.Order_ID
GROUP BY Region
ORDER BY TotalOrders DESC

 

































