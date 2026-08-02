--Checking duplicate count and removing unwanted spaces

-- Checking  Count
SELECT *
INTO OrdersClean
FROM Orders

SELECT COUNT(*)
FROM OrdersClean


SELECT*
FROM OrdersClean
WHERE Profit IS NULL

--Checking Duplicate count

SELECT
OrderID,
ProductID,
COUNT(*) AS DuplicateCount
FROM OrdersClean
GROUP BY OrderID, ProductID
HAVING COUNT(*) > 1;


SELECT *
FROM OrdersClean
WHERE CustomerName = ''
   OR ProductName = ''
   OR City = ''
   OR State = '';


   SELECT CustomerName
FROM OrdersClean;

-- Removing unwanted Spaces

UPDATE OrdersClean
SET CustomerName = LTRIM(RTRIM(CustomerName));


UPDATE OrdersClean
SET ProductName = LTRIM(RTRIM(ProductName));

UPDATE OrdersClean
SET City = LTRIM(RTRIM(City));

UPDATE OrdersClean
SET State = LTRIM(RTRIM(State));

UPDATE OrdersClean
SET Region = LTRIM(RTRIM(Region));

SELECT DISTINCT Category
FROM OrdersClean;

SELECT DISTINCT Segment
FROM OrdersClean;

SELECT *
FROM OrdersClean
WHERE ShipDate < OrderDate;


SELECT *
FROM OrdersClean
WHERE Sales < 0;

SELECT *
FROM OrdersClean
WHERE Quantity <= 0;

SELECT DISTINCT Discount
FROM OrdersClean
ORDER BY Discount;




