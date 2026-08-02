--Businees Questions

--  What are the total sales, total profit, and total quantity?

SELECT
SUM(Sales) AS TotalSales,
SUM(Profit) AS TotalProfit,
SUM(Quantity) AS TotalQuantity
FROM OrdersClean;


--Which region generates the highest sales?

SELECT
Region,
SUM(Sales) AS TotalSales
FROM OrdersClean
GROUP BY Region
ORDER BY TotalSales DESC;

--Which category is the most profitable?

SELECT
Category,
SUM(Profit) as TotalProfit
FROM OrdersClean
GROUP BY Category
Order BY TotalProfit DESC;

--Which sub-category generates the most sales

SELECT
SubCategory,
SUM(Sales) as TotalSales
FROM OrdersClean
Group BY SubCategory
Order BY TotalSales DESC;

--Top 10 customers by sales

SELECT TOP 10
CustomerName,
SUM(Sales) as TotalSales
FROM OrdersClean
GROUP BY CustomerName
ORDER BY TotalSales DESC;

--TOP 10 products By Sales

SELECT TOP 10 
ProductName,
SUM(Sales) as TotalSales
FROM OrdersClean
GROUP BY ProductName
Order BY TotalSales DESC;

--Monthly sales trend

SELECT
YEAR(OrderDate) as YEAR,
MONTH(OrderDate) as MONTH,
SUM(Sales) as TotalSales
FROM OrdersClean
GROUP BY 
YEAR(OrderDate),
MONTH(OrderDate)
ORDER BY 
YEAR,
MONTH

--Does a higher discount reduce profit?

SELECT
ROUND(Discount,2) AS Discount,
ROUND(SUM(Profit),2) AS TotalProfit
FROM OrdersClean
GROUP BY ROUND(Discount,2)
ORDER BY Discount;

--Which states are making losses?


SELECT
State,
SUM(Profit) AS TotalProfit
FROM OrdersClean
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY TotalProfit DESC;


--TOP 10 Loss making products

SELECT TOP 10
ProductName,
SUM(Profit) AS Totalprofit
FROM OrdersClean
GROUP BY ProductName
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;


--































