/*
====================================================
E-Commerce SQL Analytics
02 - Business Analysis
====================================================
*/

USE ECommerceAnalytics;
GO


/* 1. Total Revenue */

SELECT
    SUM(Amount) AS TotalRevenue
FROM Payments
WHERE PaymentStatus = 'Paid';


/* 2. Revenue by Category */

SELECT
    c.CategoryName,
    SUM(od.Quantity * od.UnitPrice) AS TotalRevenue
FROM OrderDetails od
JOIN Products p
    ON od.ProductID = p.ProductID
JOIN Categories c
    ON p.CategoryID = c.CategoryID
JOIN Orders o
    ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC;


/* 3. Top 5 Products by Revenue */

SELECT TOP 5
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Quantity * od.UnitPrice) AS TotalRevenue
FROM OrderDetails od
JOIN Products p
    ON od.ProductID = p.ProductID
JOIN Orders o
    ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY
    p.ProductID,
    p.ProductName
ORDER BY TotalRevenue DESC;


/* 4. Average Order Value */

SELECT
    ROUND(
        SUM(p.Amount) * 1.0 /
        COUNT(DISTINCT o.OrderID),
        2
    ) AS AverageOrderValue
FROM Orders o
JOIN Payments p
    ON o.OrderID = p.OrderID
WHERE o.OrderStatus = 'Completed'
  AND p.PaymentStatus = 'Paid';


/* 5. Monthly Revenue - 2025 */

SELECT
    MONTH(PaymentDate) AS RevenueMonth,
    DATENAME(MONTH, PaymentDate) AS MonthName,
    SUM(Amount) AS TotalRevenue
FROM Payments
WHERE YEAR(PaymentDate) = 2025
  AND PaymentStatus = 'Paid'
GROUP BY
    MONTH(PaymentDate),
    DATENAME(MONTH, PaymentDate)
ORDER BY RevenueMonth;


/* 6. Revenue by Payment Method */

SELECT
    PaymentMethod,
    SUM(Amount) AS TotalRevenue
FROM Payments
WHERE PaymentStatus = 'Paid'
GROUP BY PaymentMethod
ORDER BY TotalRevenue DESC;


/* 7. Order Count by Status */

SELECT
    OrderStatus,
    COUNT(*) AS OrderCount
FROM Orders
GROUP BY OrderStatus
ORDER BY OrderCount DESC;


/* 8. Revenue by Month and Year */

SELECT
    YEAR(PaymentDate) AS RevenueYear,
    MONTH(PaymentDate) AS RevenueMonth,
    SUM(Amount) AS TotalRevenue
FROM Payments
WHERE PaymentStatus = 'Paid'
GROUP BY
    YEAR(PaymentDate),
    MONTH(PaymentDate)
ORDER BY
    RevenueYear,
    RevenueMonth;