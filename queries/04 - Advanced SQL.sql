/*
====================================================
E-Commerce SQL Analytics
04 - Advanced SQL
CTEs, Subqueries and Complex Analysis
====================================================
*/

USE ECommerceAnalytics;
GO


/* ==================================================
   1. CTE - Customer Spending
   ================================================== */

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
SELECT *
FROM CustomerSpending
ORDER BY TotalSpent DESC;


/* ==================================================
   2. Highest Spending Customer Using CTE
   ================================================== */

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
SELECT TOP 1
    CustomerID,
    CustomerName,
    TotalSpent
FROM CustomerSpending
ORDER BY TotalSpent DESC;


/* ==================================================
   3. Customers Above Average Spending
   ================================================== */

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


/* ==================================================
   4. Subquery - Products Above Average Price
   ================================================== */

SELECT
    ProductID,
    ProductName,
    Price
FROM Products
WHERE Price >
(
    SELECT AVG(Price)
    FROM Products
)
ORDER BY Price DESC;


/* ==================================================
   5. Customers with Highest Order Value
   ================================================== */

WITH RankedOrders AS
(
    SELECT
        o.OrderID,
        o.CustomerID,
        p.Amount,
        ROW_NUMBER() OVER
        (
            PARTITION BY o.CustomerID
            ORDER BY p.Amount DESC
        ) AS OrderRank
    FROM Orders o
    JOIN Payments p
        ON o.OrderID = p.OrderID
    WHERE p.PaymentStatus = 'Paid'
)
SELECT
    OrderID,
    CustomerID,
    Amount
FROM RankedOrders
WHERE OrderRank = 1;


/* ==================================================
   6. Most Recent Order for Each Customer
   ================================================== */

WITH RankedOrders AS
(
    SELECT
        o.CustomerID,
        o.OrderID,
        o.OrderDate,
        ROW_NUMBER() OVER
        (
            PARTITION BY o.CustomerID
            ORDER BY o.OrderDate DESC
        ) AS RowNum
    FROM Orders o
)
SELECT
    CustomerID,
    OrderID,
    OrderDate
FROM RankedOrders
WHERE RowNum = 1;


/* ==================================================
   7. Month-over-Month Revenue Analysis
   ================================================== */

WITH MonthlyRevenue AS
(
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
),
RevenueComparison AS
(
    SELECT
        RevenueMonth,
        MonthName,
        TotalRevenue,
        LAG(TotalRevenue) OVER
        (
            ORDER BY RevenueMonth
        ) AS PreviousMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    MonthName AS Month,
    TotalRevenue,
    PreviousMonthRevenue,
    TotalRevenue - PreviousMonthRevenue AS RevenueChange,
    ROUND(
        (TotalRevenue - PreviousMonthRevenue) * 100.0
        / NULLIF(PreviousMonthRevenue, 0),
        2
    ) AS RevenueChangePercent
FROM RevenueComparison
ORDER BY RevenueMonth;


/* ==================================================
   8. Monthly Revenue with Next Month Revenue
   ================================================== */

WITH MonthlyRevenue AS
(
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
)
SELECT
    MonthName AS Month,
    TotalRevenue,

    LAG(TotalRevenue) OVER
    (
        ORDER BY RevenueMonth
    ) AS PreviousMonthRevenue,

    LEAD(TotalRevenue) OVER
    (
        ORDER BY RevenueMonth
    ) AS NextMonthRevenue

FROM MonthlyRevenue
ORDER BY RevenueMonth;