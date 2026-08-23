/*
============================================================
E-COMMERCE SQL ANALYTICS PROJECT
03 - Generate Large Sample Dataset

Database : ECommerceAnalytics
SQL Server / SSMS

DATA GENERATED:
    Categories   = 10
    Products     = 100
    Customers    = 1,000
    Orders       = 2,000
    OrderDetails = 4,000
    Payments     = 2,000

Total Records = 9,110
============================================================
*/

USE ECommerceAnalytics;
GO

SET NOCOUNT ON;
GO


/* ==========================================================
   STEP 1: CLEAR EXISTING DATA
   Child tables first because of foreign keys
   ========================================================== */

DELETE FROM Payments;
DELETE FROM OrderDetails;
DELETE FROM Orders;
DELETE FROM Products;
DELETE FROM Customers;
DELETE FROM Categories;
GO


/* ==========================================================
   STEP 2: CREATE NUMBER GENERATOR
   ========================================================== */

IF OBJECT_ID('tempdb..#Numbers') IS NOT NULL
    DROP TABLE #Numbers;

SELECT TOP (5000)
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
INTO #Numbers
FROM sys.all_objects A
CROSS JOIN sys.all_objects B;
GO


/* ==========================================================
   STEP 3: INSERT 10 CATEGORIES
   ========================================================== */

INSERT INTO Categories
(
    CategoryID,
    CategoryName
)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books'),
(4, 'Home & Kitchen'),
(5, 'Sports'),
(6, 'Beauty'),
(7, 'Furniture'),
(8, 'Toys'),
(9, 'Grocery'),
(10, 'Accessories');
GO


/* ==========================================================
   STEP 4: INSERT 100 PRODUCTS
   ========================================================== */

INSERT INTO Products
(
    ProductID,
    ProductName,
    CategoryID,
    Price,
    StockQuantity
)
SELECT
    Number AS ProductID,

    CASE ((Number - 1) % 10) + 1
        WHEN 1 THEN 'Laptop'
        WHEN 2 THEN 'T-Shirt'
        WHEN 3 THEN 'SQL Book'
        WHEN 4 THEN 'Coffee Maker'
        WHEN 5 THEN 'Football'
        WHEN 6 THEN 'Face Wash'
        WHEN 7 THEN 'Office Chair'
        WHEN 8 THEN 'Toy Car'
        WHEN 9 THEN 'Organic Rice'
        WHEN 10 THEN 'Watch'
    END
    + ' ' + CAST(Number AS VARCHAR(10)) AS ProductName,

    ((Number - 1) % 10) + 1 AS CategoryID,

    CAST(
        CASE ((Number - 1) % 10) + 1

            WHEN 1 THEN
                15000 + ((Number * 137) % 60000)

            WHEN 2 THEN
                500 + ((Number * 47) % 3000)

            WHEN 3 THEN
                300 + ((Number * 31) % 2500)

            WHEN 4 THEN
                1000 + ((Number * 83) % 10000)

            WHEN 5 THEN
                500 + ((Number * 41) % 5000)

            WHEN 6 THEN
                300 + ((Number * 29) % 4000)

            WHEN 7 THEN
                5000 + ((Number * 101) % 30000)

            WHEN 8 THEN
                300 + ((Number * 37) % 5000)

            WHEN 9 THEN
                100 + ((Number * 17) % 2000)

            WHEN 10 THEN
                1000 + ((Number * 59) % 15000)

        END
        AS DECIMAL(10,2)
    ) AS Price,

    10 + ((Number * 23) % 200) AS StockQuantity

FROM #Numbers
WHERE Number <= 100;
GO


/* ==========================================================
   STEP 5: INSERT 1,000 CUSTOMERS
   ========================================================== */

INSERT INTO Customers
(
    CustomerID,
    FirstName,
    LastName,
    Email,
    City,
    RegistrationDate
)
SELECT
    Number AS CustomerID,

    'Customer' + CAST(Number AS VARCHAR(10)) AS FirstName,

    'User' + CAST(Number AS VARCHAR(10)) AS LastName,

    'customer' + CAST(Number AS VARCHAR(10))
        + '@example.com' AS Email,

    CASE Number % 10
        WHEN 0 THEN 'Chennai'
        WHEN 1 THEN 'Hyderabad'
        WHEN 2 THEN 'Bangalore'
        WHEN 3 THEN 'Pune'
        WHEN 4 THEN 'Mumbai'
        WHEN 5 THEN 'Delhi'
        WHEN 6 THEN 'Kolkata'
        WHEN 7 THEN 'Kochi'
        WHEN 8 THEN 'Ahmedabad'
        ELSE 'Vijayawada'
    END AS City,

    DATEADD(
        DAY,
        -(Number % 1000),
        '2025-12-31'
    ) AS RegistrationDate

FROM #Numbers
WHERE Number <= 1000;
GO


/* ==========================================================
   STEP 6: INSERT 2,000 ORDERS
   ========================================================== */

INSERT INTO Orders
(
    OrderID,
    CustomerID,
    OrderDate,
    OrderStatus
)
SELECT
    100000 + Number AS OrderID,

    ((Number - 1) % 1000) + 1 AS CustomerID,

    DATEADD(
        DAY,
        Number % 365,
        '2025-01-01'
    ) AS OrderDate,

    CASE
        WHEN Number % 20 IN (0,1)
            THEN 'Cancelled'

        WHEN Number % 20 IN (2,3)
            THEN 'Pending'

        ELSE 'Completed'
    END AS OrderStatus

FROM #Numbers
WHERE Number <= 2000;
GO


/* ==========================================================
   STEP 7: INSERT 4,000 ORDER DETAILS
   2 products per order
   ========================================================== */

INSERT INTO OrderDetails
(
    OrderDetailID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
SELECT
    ((o.OrderID - 100000) * 2)
        - 2
        + n.LineNumber AS OrderDetailID,

    o.OrderID,

    CASE
        WHEN n.LineNumber = 1
            THEN ((o.OrderID - 100000) % 100) + 1

        ELSE
            (((o.OrderID - 100000) * 7) % 100) + 1
    END AS ProductID,

    1 + ((o.OrderID + n.LineNumber) % 5)
        AS Quantity,

    p.Price AS UnitPrice

FROM Orders o

CROSS JOIN
(
    SELECT 1 AS LineNumber
    UNION ALL
    SELECT 2
) n

JOIN Products p
    ON p.ProductID =
        CASE
            WHEN n.LineNumber = 1
                THEN ((o.OrderID - 100000) % 100) + 1

            ELSE
                (((o.OrderID - 100000) * 7) % 100) + 1
        END;
GO



/* ==========================================================
   STEP 8: INSERT 2,000 PAYMENTS
   Payment amount = total order value
   ========================================================== */

INSERT INTO Payments
(
    PaymentID,
    OrderID,
    PaymentDate,
    Amount,
    PaymentMethod,
    PaymentStatus
)
SELECT
    200000 + o.OrderID - 100000 AS PaymentID,

    o.OrderID,

    o.OrderDate AS PaymentDate,

    CAST(
        SUM(
            od.Quantity * od.UnitPrice
        )
        AS DECIMAL(10,2)
    ) AS Amount,

    CASE o.OrderID % 4
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Debit Card'
        ELSE 'Net Banking'
    END AS PaymentMethod,

    CASE
        WHEN o.OrderStatus = 'Cancelled'
            THEN 'Refunded'

        WHEN o.OrderID % 25 = 0
            THEN 'Failed'

        ELSE 'Paid'
    END AS PaymentStatus

FROM Orders o

JOIN OrderDetails od
    ON o.OrderID = od.OrderID

GROUP BY
    o.OrderID,
    o.OrderDate,
    o.OrderStatus;
GO


/* ==========================================================
   STEP 9: REMOVE TEMP TABLE
   ========================================================== */

DROP TABLE #Numbers;
GO


/* ==========================================================
   STEP 10: VERIFY RECORD COUNTS
   ========================================================== */

SELECT 'Categories' AS TableName, COUNT(*) AS RecordCount
FROM Categories

UNION ALL

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Customers', COUNT(*)
FROM Customers

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'OrderDetails', COUNT(*)
FROM OrderDetails

UNION ALL

SELECT 'Payments', COUNT(*)
FROM Payments;
GO
