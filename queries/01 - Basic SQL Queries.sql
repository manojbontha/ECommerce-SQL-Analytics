/*
====================================================
E-Commerce SQL Analytics
01 - Basic SQL Queries
Database: ECommerceAnalytics
====================================================
*/

USE ECommerceAnalytics;
GO


/* 1. Display all customers */
SELECT *
FROM Customers;


/* 2. Display all products */
SELECT *
FROM Products;


/* 3. Display all categories */
SELECT *
FROM Categories;


/* 4. Display all orders */
SELECT *
FROM Orders;


/* 5. Display all payments */
SELECT *
FROM Payments;


/* 6. Count total customers */
SELECT
    COUNT(*) AS TotalCustomers
FROM Customers;


/* 7. Count total products */
SELECT
    COUNT(*) AS TotalProducts
FROM Products;


/* 8. Find the highest-priced product */
SELECT
    MAX(Price) AS HighestProductPrice
FROM Products;


/* 9. Find the lowest-priced product */
SELECT
    MIN(Price) AS LowestProductPrice
FROM Products;


/* 10. Find average product price */
SELECT
    ROUND(AVG(Price), 2) AS AverageProductPrice
FROM Products;


/* 11. Display products from highest to lowest price */
SELECT
    ProductID,
    ProductName,
    Price,
    StockQuantity
FROM Products
ORDER BY Price DESC;


/* 12. Find total inventory quantity */
SELECT
    SUM(StockQuantity) AS TotalInventory
FROM Products;


/* 13. Find total revenue from successfully paid payments */
SELECT
    SUM(Amount) AS TotalRevenue
FROM Payments
WHERE PaymentStatus = 'Paid';


/* 14. Count completed orders */
SELECT
    COUNT(*) AS CompletedOrders
FROM Orders
WHERE OrderStatus = 'Completed';


/* 15. Find average paid payment */
SELECT
    ROUND(AVG(Amount), 2) AS AveragePaidPayment
FROM Payments
WHERE PaymentStatus = 'Paid';


/* 16. Display customers with their orders */
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.OrderDate,
    o.OrderStatus
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate DESC;


/* 17. Display products with their categories */
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.Price,
    p.StockQuantity
FROM Products p
JOIN Categories c
    ON p.CategoryID = c.CategoryID
ORDER BY p.Price DESC;