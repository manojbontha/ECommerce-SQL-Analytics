\# E-Commerce SQL Analytics



\## 📊 Project Overview



This project analyzes an e-commerce business using Microsoft SQL Server.



The objective is to transform transactional data into meaningful business insights related to:



\- Revenue

\- Customers

\- Products

\- Orders

\- Categories

\- Payments

\- Customer segmentation

\- Monthly revenue trends

\- Customer purchasing behavior



The project uses SQL Server and demonstrates SQL skills ranging from basic queries to advanced window functions.



\---



\## 🎯 Business Objectives



The project answers important business questions such as:



1\. What is the total revenue generated?

2\. Which product categories generate the most revenue?

3\. Which products are the best sellers?

4\. Who are the highest-value customers?

5\. Which customers make repeat purchases?

6\. Which customers have never placed an order?

7\. What is the average order value?

8\. How are customers segmented based on spending?

9\. How does revenue change month over month?

10\. Which products have the highest prices?

11\. What payment methods are most commonly used?

12\. Which customers spend above the average customer spending?



\---



\## 🗄️ Database Schema



The project contains six main tables.



\### Categories



Stores product category information.



| Column | Description |

|---|---|

| CategoryID | Unique category identifier |

| CategoryName | Category name |



\### Products



Stores information about products.



| Column | Description |

|---|---|

| ProductID | Unique product identifier |

| ProductName | Product name |

| CategoryID | Product category |

| Price | Product price |

| StockQuantity | Available stock |



\### Customers



Stores customer information.



| Column | Description |

|---|---|

| CustomerID | Unique customer identifier |

| FirstName | Customer first name |

| LastName | Customer last name |

| Email | Customer email |

| City | Customer city |

| RegistrationDate | Customer registration date |



\### Orders



Stores customer order information.



| Column | Description |

|---|---|

| OrderID | Unique order identifier |

| CustomerID | Customer who placed the order |

| OrderDate | Date of order |

| OrderStatus | Order status |



\### OrderDetails



Stores individual products within each order.



| Column | Description |

|---|---|

| OrderDetailID | Unique order-detail identifier |

| OrderID | Related order |

| ProductID | Purchased product |

| Quantity | Quantity purchased |

| UnitPrice | Product price at purchase |



\### Payments



Stores payment information.



| Column | Description |

|---|---|

| PaymentID | Unique payment identifier |

| OrderID | Related order |

| PaymentDate | Payment date |

| Amount | Payment amount |

| PaymentMethod | Payment method |

| PaymentStatus | Payment status |



\---



\## 🔗 Table Relationships



```text

Categories

&#x20;    │

&#x20;    │ 1

&#x20;    │

&#x20;    │ \*

Products

&#x20;    │

&#x20;    │

&#x20;    │

&#x20;    └───────────────┐

&#x20;                    │

&#x20;                    │

Customers            │

&#x20;  │                 │

&#x20;  │ 1               │

&#x20;  │                 │

&#x20;  │ \*               │

&#x20;Orders ─────────────┘

&#x20;  │

&#x20;  │ 1

&#x20;  │

&#x20;  │ \*

OrderDetails

&#x20;  │

&#x20;  │ \*

&#x20;  │

Products





Orders

&#x20;  │

&#x20;  │ 1

&#x20;  │

&#x20;  │ 1

Payments



\-------------------------------------------------------------



📈 Dataset



The project uses a generated e-commerce dataset containing:



Table	Records

Categories	10

Products	100

Customers	1,000

Orders	2,000

OrderDetails	4,000

Payments	2,000

Total	9,110



The dataset contains transactions across 2025 and includes multiple cities, product categories, payment methods and order statuses.



🛠️ Technologies Used

Microsoft SQL Server

SQL Server Management Studio (SSMS)

T-SQL

GitHub



📚 SQL Concepts Demonstrated

Basic SQL

SELECT

WHERE

ORDER BY

DISTINCT

TOP

COUNT

SUM

AVG

MIN

MAX

Intermediate SQL

INNER JOIN

LEFT JOIN

GROUP BY

HAVING

CASE statements

Aggregate functions

Date functions

String functions

Advanced SQL

Common Table Expressions (CTEs)

Subqueries

ROW\_NUMBER()

RANK()

DENSE\_RANK()

LAG()

LEAD()

PARTITION BY

Window Functions

Month-over-Month analysis

Customer segmentation



📁 Project Structure

ECommerce-SQL-Analytics

│

├── README.md

│

├── database

│   ├── 01\_Create\_Database.sql

│   ├── 02\_Create\_Tables.sql

│   └── 03\_Insert\_Data.sql

│

└── queries

&#x20;   ├── 01\_Basic\_Queries.sql

&#x20;   ├── 02\_Business\_Analysis.sql

&#x20;   ├── 03\_Customer\_Analysis.sql

&#x20;   ├── 04\_Advanced\_SQL.sql

&#x20;   └── 05\_Window\_Functions.sql



🔍 Key SQL Analysis

Total Revenue



Calculates the total successfully paid revenue.



SELECT

&#x20;   SUM(Amount) AS TotalRevenue

FROM Payments

WHERE PaymentStatus = 'Paid';

Top Products



Identifies products generating the highest revenue.



SELECT TOP 5

&#x20;   p.ProductName,

&#x20;   SUM(od.Quantity \* od.UnitPrice) AS TotalRevenue

FROM OrderDetails od

JOIN Products p

&#x20;   ON od.ProductID = p.ProductID

JOIN Orders o

&#x20;   ON od.OrderID = o.OrderID

WHERE o.OrderStatus = 'Completed'

GROUP BY p.ProductName

ORDER BY TotalRevenue DESC;

Customer Segmentation



Customers are classified into:



High Value

Medium Value

Low Value



based on their total spending.



Month-over-Month Revenue



The LAG() window function is used to compare monthly revenue with the previous month.



LAG(TotalRevenue) OVER

(

&#x20;   ORDER BY RevenueMonth

)



Revenue growth is calculated using:



Current Month Revenue

&#x20;       -

Previous Month Revenue



and the percentage change is calculated as:



(Current Month - Previous Month)

\-------------------------------- × 100

Previous Month



💼 Business Insights



This project can help an e-commerce business:



Identify high-value customers

Identify repeat customers

Discover top-performing products

Compare category performance

Monitor monthly revenue trends

Understand customer purchasing behavior

Identify customers who have never ordered

Analyze payment methods

Measure average order value

Identify revenue growth or decline



▶️ How to Run the Project

Step 1: Install SQL Server



Install Microsoft SQL Server and SQL Server Management Studio.



Step 2: Create the database



Run:



database/01\_Create\_Database.sql

Step 3: Create the tables



Run:



database/02\_Create\_Tables.sql

Step 4: Generate the sample dataset



Run:



database/03\_Insert\_Data.sql



This generates the complete sample dataset.



Step 5: Run the analysis



Execute the SQL scripts inside:



queries/



Start with:



01\_Basic\_Queries.sql



and continue through:



05\_Window\_Functions.sql

🚀 Learning Outcomes



Through this project, I practiced:



Designing relational databases

Creating primary and foreign keys

Working with multiple related tables

Writing complex JOIN queries

Performing business analysis using SQL

Writing CTEs and subqueries

Using window functions

Performing customer segmentation

Performing revenue analysis

Performing month-over-month analysis



👨‍💻 Author



Manoj Bontha



SQL | Data Analytics | Azure | Python | Power BI



⭐ Project Purpose



This project was developed as a SQL portfolio project to demonstrate practical SQL Server skills and business-oriented data analysis.

























