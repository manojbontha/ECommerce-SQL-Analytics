/*
====================================================
E-Commerce SQL Analytics
02 - Create Tables
====================================================
*/

USE ECommerceAnalytics;
GO


/* ==================================================
   1. Categories
   ================================================== */

IF OBJECT_ID('Categories', 'U') IS NULL
BEGIN
    CREATE TABLE Categories
    (
        CategoryID INT PRIMARY KEY,
        CategoryName VARCHAR(100) NOT NULL
    );
END;
GO


/* ==================================================
   2. Products
   ================================================== */

IF OBJECT_ID('Products', 'U') IS NULL
BEGIN
    CREATE TABLE Products
    (
        ProductID INT PRIMARY KEY,
        ProductName VARCHAR(150) NOT NULL,
        CategoryID INT NOT NULL,
        Price DECIMAL(10,2) NOT NULL,
        StockQuantity INT NOT NULL,

        CONSTRAINT FK_Products_Categories
            FOREIGN KEY (CategoryID)
            REFERENCES Categories(CategoryID)
    );
END;
GO


/* ==================================================
   3. Customers
   ================================================== */

IF OBJECT_ID('Customers', 'U') IS NULL
BEGIN
    CREATE TABLE Customers
    (
        CustomerID INT PRIMARY KEY,
        FirstName VARCHAR(100) NOT NULL,
        LastName VARCHAR(100) NOT NULL,
        Email VARCHAR(150),
        City VARCHAR(100),
        RegistrationDate DATE
    );
END;
GO


/* ==================================================
   4. Orders
   ================================================== */

IF OBJECT_ID('Orders', 'U') IS NULL
BEGIN
    CREATE TABLE Orders
    (
        OrderID INT PRIMARY KEY,
        CustomerID INT NOT NULL,
        OrderDate DATE NOT NULL,
        OrderStatus VARCHAR(50) NOT NULL,

        CONSTRAINT FK_Orders_Customers
            FOREIGN KEY (CustomerID)
            REFERENCES Customers(CustomerID)
    );
END;
GO


/* ==================================================
   5. OrderDetails
   ================================================== */

IF OBJECT_ID('OrderDetails', 'U') IS NULL
BEGIN
    CREATE TABLE OrderDetails
    (
        OrderDetailID INT PRIMARY KEY,
        OrderID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,

        CONSTRAINT FK_OrderDetails_Orders
            FOREIGN KEY (OrderID)
            REFERENCES Orders(OrderID),

        CONSTRAINT FK_OrderDetails_Products
            FOREIGN KEY (ProductID)
            REFERENCES Products(ProductID)
    );
END;
GO


/* ==================================================
   6. Payments
   ================================================== */

IF OBJECT_ID('Payments', 'U') IS NULL
BEGIN
    CREATE TABLE Payments
    (
        PaymentID INT PRIMARY KEY,
        OrderID INT NOT NULL,
        PaymentDate DATE NOT NULL,
        Amount DECIMAL(10,2) NOT NULL,
        PaymentMethod VARCHAR(50),
        PaymentStatus VARCHAR(50),

        CONSTRAINT FK_Payments_Orders
            FOREIGN KEY (OrderID)
            REFERENCES Orders(OrderID)
    );
END;
GO