-- 1. Top 5 Products by Sales
SELECT Description,
       SUM(Quantity * UnitPrice) AS TotalSales
FROM online_retail
WHERE Quantity > 0 AND UnitPrice > 0
GROUP BY Description
ORDER BY TotalSales DESC
LIMIT 5;

-- 2. Monthly Sales Trend
SELECT strftime('%Y-%m', InvoiceDate) AS Month,
       SUM(Quantity * UnitPrice) AS MonthlySales
FROM online_retail
WHERE Quantity > 0 AND UnitPrice > 0
GROUP BY Month
ORDER BY Month;

-- 3. Customer Segmentation
SELECT CustomerID,
       SUM(Quantity * UnitPrice) AS TotalSpend,
       CASE
           WHEN SUM(Quantity * UnitPrice) >= 10000 THEN 'High Value'
           WHEN SUM(Quantity * UnitPrice) >= 3000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS Segment
FROM online_retail
WHERE CustomerID IS NOT NULL
AND Quantity > 0 AND UnitPrice > 0
GROUP BY CustomerID;

-- 4. Top 10 Customers
SELECT CustomerID,
       SUM(Quantity * UnitPrice) AS Revenue
FROM online_retail
WHERE CustomerID IS NOT NULL
AND Quantity > 0 AND UnitPrice > 0
GROUP BY CustomerID
ORDER BY Revenue DESC
LIMIT 10;

-- 5. Country-wise Sales
SELECT Country,
       SUM(Quantity * UnitPrice) AS TotalSales
FROM online_retail
WHERE Quantity > 0 AND UnitPrice > 0
GROUP BY Country
ORDER BY TotalSales DESC;

-- 6. Total Revenue
SELECT SUM(Quantity * UnitPrice) AS TotalRevenue
FROM online_retail
WHERE Quantity > 0 AND UnitPrice > 0;

-- 7. Best-selling Products
SELECT Description,
       SUM(Quantity) AS TotalQuantity
FROM online_retail
WHERE Quantity > 0
GROUP BY Description
ORDER BY TotalQuantity DESC
LIMIT 10;

-- 8. Average Order Value
SELECT AVG(OrderTotal) AS AverageOrderValue
FROM (
    SELECT InvoiceNo,
           SUM(Quantity * UnitPrice) AS OrderTotal
    FROM online_retail
    WHERE Quantity > 0 AND UnitPrice > 0
    GROUP BY InvoiceNo
);

-- 9. Monthly Customer Count
SELECT strftime('%Y-%m', InvoiceDate) AS Month,
       COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM online_retail
WHERE CustomerID IS NOT NULL AND Quantity > 0
GROUP BY Month
ORDER BY Month;

-- 10. Highest Revenue Products
SELECT Description,
       SUM(Quantity * UnitPrice) AS TotalRevenue
FROM online_retail
WHERE Quantity > 0 AND UnitPrice > 0
GROUP BY Description
ORDER BY TotalRevenue DESC
LIMIT 10;
