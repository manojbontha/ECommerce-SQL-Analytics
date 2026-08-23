/*
====================================================
E-Commerce SQL Analytics
03 - Customer Analysis
====================================================
*/

USE ECommerceAnalytics;
GO


/* 1. Customer Total Spending */

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(p.Amount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
JOIN Payments p
    ON o.OrderID = p.OrderID
WHERE p.PaymentStatus = 'Paid'
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY TotalSpent DESC;


/* 2. Repeat Customers */

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS OrderCount
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Completed'
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
HAVING COUNT(o.OrderID) > 1
ORDER BY OrderCount DESC;


/* 3. Highest-Value Customer */

SELECT TOP 1
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(p.Amount) AS TotalSpent
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
JOIN Payments p
    ON o.OrderID = p.OrderID
WHERE p.PaymentStatus = 'Paid'
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY TotalSpent DESC;


/* 4. Customers Who Never Placed an Order */

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


/* 5. Customer Segmentation */

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(od.Quantity * od.UnitPrice) AS TotalSpent,
    CASE
        WHEN SUM(od.Quantity * od.UnitPrice) > 50000
            THEN 'High Value'
        WHEN SUM(od.Quantity * od.UnitPrice) >= 20000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerSegment
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
    ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY TotalSpent DESC;


/* 6. Customers Spending Above Average */

WITH CustomerSpending AS
(
    SELECT
        c.CustomerID,
        CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
        SUM(p.Amount) AS TotalSpent
    FROM Customers c
    JOIN Orders o
        ON c.CustomerID = o.CustomerID
    JOIN Payments p
        ON o.OrderID = p.OrderID
    WHERE p.PaymentStatus = 'Paid'
    GROUP BY
        c.CustomerID,
        c.FirstName,
        c.LastName
)
SELECT
    CustomerID,
    CustomerName,
    TotalSpent
FROM CustomerSpending
WHERE TotalSpent >
(
    SELECT AVG(TotalSpent)
    FROM CustomerSpending
)
ORDER BY TotalSpent DESC;


/* 7. Customers with More Than One Order */

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
HAVING COUNT(o.OrderID) > 1
ORDER BY TotalOrders DESC;