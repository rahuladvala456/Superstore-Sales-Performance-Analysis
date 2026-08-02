-- Find  total sales,profit and quantity ecah region

-- total SALES by region
SELECT
Region,
SUM(Sales) as TotalSales
From vwSales
Group by Region


-- Total profit by region
SELECT
Region,
SUM(Profit) as TotalProfit
From vwSales
Group by Region

-- Total profits by quantity

SELECT
Region,
SUM(Quantity) as TotalQuantity
From vwSales
GROUP BY Region
ORDER BY TotalQuantity DESC;

--Monthly SALES

SELECT 
YEAR(OrderDate) as SalesYear,
DATENAME(MONTH,OrderDate) as SalesMonth,
SUM(Sales) as TotalSales
FROM vwSales
GROUP BY YEAR(OrderDate),
DATENAME(MONTH,OrderDate),
MONTH(OrderDate)
ORDER BY  YEAR(OrderDate),
 MONTH(OrderDate)
























