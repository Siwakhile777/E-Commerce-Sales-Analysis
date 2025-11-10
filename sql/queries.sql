-- E-COMMERCE SALES ANALYSIS - SQL QUERIES
-- All 8 queries for comprehensive business analysis

-- Query 1: Monthly Sales Trends
SELECT 
    YEAR(InvoiceDate) AS SalesYear,
    MONTH(InvoiceDate) AS SalesMonth,
    COUNT(DISTINCT InvoiceNo) AS TotalOrders,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    ROUND(SUM(TotalPrice), 2) AS TotalRevenue,
    ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM transactions
GROUP BY SalesYear, SalesMonth
ORDER BY SalesYear, SalesMonth;

-- Query 2: Top Products by Revenue
SELECT 
    StockCode,
    Description,
    SUM(Quantity) AS TotalQuantitySold,
    ROUND(SUM(TotalPrice), 2) AS TotalRevenue,
    COUNT(DISTINCT InvoiceNo) AS TimesOrdered
FROM transactions
GROUP BY StockCode, Description
ORDER BY TotalRevenue DESC
LIMIT 20;

-- Query 3: Top Customers by Spending
SELECT 
    CustomerID,
    Country,
    COUNT(DISTINCT InvoiceNo) AS TotalOrders,
    ROUND(SUM(TotalPrice), 2) AS TotalSpending,
    ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM transactions
GROUP BY CustomerID, Country
ORDER BY TotalSpending DESC
LIMIT 20;

-- Query 4: Average Order Value Trend
SELECT 
    YEAR(InvoiceDate) AS SalesYear,
    MONTH(InvoiceDate) AS SalesMonth,
    ROUND(AVG(TotalPrice), 2) AS AvgOrderValue,
    COUNT(DISTINCT InvoiceNo) AS TotalOrders
FROM transactions
GROUP BY SalesYear, SalesMonth
ORDER BY SalesYear, SalesMonth;

-- Query 5: Customer Segmentation
SELECT 
    CASE 
        WHEN TotalSpend >= 5000 THEN 'Premium'
        WHEN TotalSpend >= 2000 THEN 'Gold'
        WHEN TotalSpend >= 500 THEN 'Silver'
        ELSE 'Bronze'
    END AS Segment,
    COUNT(*) AS CustomerCount,
    ROUND(AVG(TotalSpend), 2) AS AvgSpend,
    ROUND(SUM(TotalSpend), 2) AS SegmentRevenue
FROM (SELECT CustomerID, SUM(TotalPrice) AS TotalSpend FROM transactions GROUP BY CustomerID) t
GROUP BY Segment;

-- Query 6: Revenue by Country
SELECT 
    Country,
    COUNT(DISTINCT CustomerID) AS Customers,
    ROUND(SUM(TotalPrice), 2) AS TotalRevenue,
    ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM transactions
GROUP BY Country
ORDER BY TotalRevenue DESC;

-- Query 7: Repeat Customer Analysis
SELECT 
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    SUM(CASE WHEN OrderCount > 1 THEN 1 ELSE 0 END) AS RepeatCustomers,
    ROUND(100.0 * SUM(CASE WHEN OrderCount > 1 THEN 1 ELSE 0 END) / COUNT(DISTINCT CustomerID), 2) AS RepeatRate
FROM (SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS OrderCount FROM transactions GROUP BY CustomerID) t;

-- Query 8: Product Categories Performance
SELECT 
    LEFT(StockCode, 3) AS Category,
    COUNT(DISTINCT Description) AS UniqueProducts,
    SUM(Quantity) AS TotalQuantity,
    ROUND(SUM(TotalPrice), 2) AS CategoryRevenue,
    ROUND(AVG(TotalPrice), 2) AS AvgOrderValue
FROM transactions
GROUP BY Category
ORDER BY CategoryRevenue DESC;
