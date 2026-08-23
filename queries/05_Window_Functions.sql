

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
        LAG(TotalRevenue) OVER (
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