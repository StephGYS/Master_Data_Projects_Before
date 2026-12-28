/*
=========================================================
PROJECT 3: NOVA RETAIL
MASTER DATABASE SCRIPT
Stage 2 — Analytical SQL views
=========================================================

Purpose:
Create reusable views for sales, expenses, returns, and profitability.

=========================================================
*/

/*=======================================================
View 1 — Detailed sales analysis
=======================================================*/

USE NOVA_RETAIL;
GO

CREATE OR ALTER VIEW dbo.vw_SalesDetail
AS
SELECT
    fs.SalesID,
    fs.TransactionID,
    fs.SaleDate,

    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName)
        AS CustomerName,
    c.CustomerSegment,

    p.ProductID,
    p.ProductName,
    p.Category AS ProductCategory,
    p.Brand,

    st.StoreID,
    st.StoreName,
    st.City,

    pm.PaymentMethodName,

    fs.Quantity,
    fs.UnitPrice,
    p.UnitCost,
    fs.DiscountAmount,

    CAST( --CAST: convert into
        fs.Quantity * fs.UnitPrice
        AS DECIMAL(12,2)
    ) AS GrossSales,

    CAST(
        fs.Quantity * fs.UnitPrice
        - fs.DiscountAmount
        AS DECIMAL(12,2)
    ) AS NetSales,

    CAST(
        fs.Quantity * p.UnitCost
        AS DECIMAL(12,2)
    ) AS COGS, --Cost of goods sold (COGS)

    CAST(
        fs.Quantity * fs.UnitPrice
        - fs.DiscountAmount
        - fs.Quantity * p.UnitCost
        AS DECIMAL(12,2)
    ) AS GrossProfit

FROM dbo.FactSales fs

INNER JOIN dbo.DimCustomers c --INNER JOIN: combine tables and returns only the records that matching value
    ON fs.CustomerID = c.CustomerID

INNER JOIN dbo.DimProducts p
    ON fs.ProductID = p.ProductID

INNER JOIN dbo.DimStores st
    ON fs.StoreID = st.StoreID

INNER JOIN dbo.DimPaymentMethods pm
    ON fs.PaymentMethodID = pm.PaymentMethodID;
GO

--Test View 1
--SELECT TOP 20 *
--FROM dbo.vw_SalesDetail
--ORDER BY SaleDate;

/*=======================================================
View 2 — Returns analysis
=======================================================*/
USE NOVA_RETAIL;
GO 

CREATE OR ALTER VIEW dbo.vw_ReturnsDetail
AS
SELECT
    fr.ReturnID,
    fr.ReturnDate,

    fs.SalesID,
    fs.TransactionID,
    fs.SaleDate,

    p.ProductID,
    p.ProductName,
    p.Category AS ProductCategory,

    st.StoreName,

    fr.ReturnQuantity,
    fr.RefundAmount,
    fr.ReturnReason,

    CAST(
        fr.ReturnQuantity * p.UnitCost
        AS DECIMAL(12,2)
    ) AS ReturnedCOGS

FROM dbo.FactSalesReturns fr

INNER JOIN dbo.FactSales fs
    ON fr.SalesID = fs.SalesID

INNER JOIN dbo.DimProducts p
    ON fs.ProductID = p.ProductID

INNER JOIN dbo.DimStores st
    ON fs.StoreID = st.StoreID;
GO

/*=======================================================
View 3 — Operating expenses analysis
=======================================================*/
USE NOVA_RETAIL;
GO 

CREATE OR ALTER VIEW dbo.vw_ExpenseDetail
AS
SELECT
    fe.ExpenseID,
    fe.ExpenseDate,

    st.StoreID,
    st.StoreName,
    st.City,

    ec.ExpenseCategoryID,
    ec.CategoryName,
    ec.ExpenseType,

    fe.Description,
    fe.Amount

FROM dbo.FactExpenses fe

INNER JOIN dbo.DimStores st
    ON fe.StoreID = st.StoreID

INNER JOIN dbo.DimExpenseCategories ec
    ON fe.ExpenseCategoryID =
       ec.ExpenseCategoryID;
GO


/*=======================================================
View 4 — Monthly sales
=======================================================*/

USE NOVA_RETAIL;
GO 
CREATE OR ALTER VIEW dbo.vw_MonthlySales
AS
SELECT
    DATEFROMPARTS(
        YEAR(SaleDate),
        MONTH(SaleDate),
        1
    ) AS MonthStart,

    YEAR(SaleDate) AS SalesYear,
    MONTH(SaleDate) AS SalesMonth,

    COUNT(*) AS TotalSalesLines,

    COUNT(DISTINCT TransactionID)
        AS UniqueTransactions,

    SUM(Quantity) AS TotalUnitsSold,

    SUM(Quantity * UnitPrice)
        AS GrossRevenue,

    SUM(DiscountAmount)
        AS TotalDiscounts,

    SUM(
        Quantity * UnitPrice - DiscountAmount
    ) AS NetSales,

    SUM(Quantity * UnitCost)
        AS GrossCOGS

FROM dbo.vw_SalesDetail

GROUP BY
    YEAR(SaleDate),
    MONTH(SaleDate);
GO

/*=======================================================
View 5 — Monthly expenses
=======================================================*/
USE NOVA_RETAIL;
GO
CREATE OR ALTER VIEW dbo.vw_MonthlyExpenses
AS
SELECT
    DATEFROMPARTS(
        YEAR(ExpenseDate),
        MONTH(ExpenseDate),
        1
    ) AS MonthStart,

    YEAR(ExpenseDate) AS ExpenseYear,
    MONTH(ExpenseDate) AS ExpenseMonth,

    COUNT(*) AS NumberOfExpenses,

    SUM(Amount) AS MonthlyExpenses

FROM dbo.vw_ExpenseDetail

GROUP BY
    YEAR(ExpenseDate),
    MONTH(ExpenseDate);
GO

/*=======================================================
View 6 — Monthly profitability
=======================================================*/
USE NOVA_RETAIL;
GO
CREATE OR ALTER VIEW dbo.vw_MonthlyProfitability
AS

WITH MonthlyReturns AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(ReturnDate),
            MONTH(ReturnDate),
            1
        ) AS MonthStart,

        SUM(RefundAmount) AS Refunds,

        SUM(ReturnedCOGS) AS ReturnedCOGS

    FROM dbo.vw_ReturnsDetail

    GROUP BY
        YEAR(ReturnDate),
        MONTH(ReturnDate)
),

MonthList AS
(
    SELECT MonthStart
    FROM dbo.vw_MonthlySales

    UNION

    SELECT MonthStart
    FROM dbo.vw_MonthlyExpenses

    UNION

    SELECT MonthStart
    FROM MonthlyReturns
)

SELECT
    YEAR(m.MonthStart) AS FinancialYear,

    MONTH(m.MonthStart) AS FinancialMonth,

    m.MonthStart,

    COALESCE(s.NetSales, 0) AS NetSales,

    COALESCE(r.Refunds, 0) AS Refunds,

    COALESCE(s.NetSales, 0)
        - COALESCE(r.Refunds, 0)
        AS NetRevenue,

    COALESCE(s.GrossCOGS, 0)
        - COALESCE(r.ReturnedCOGS, 0)
        AS NetCOGS,

    COALESCE(s.NetSales, 0)
        - COALESCE(r.Refunds, 0)
        - COALESCE(s.GrossCOGS, 0)
        + COALESCE(r.ReturnedCOGS, 0)
        AS GrossProfit,

    COALESCE(e.MonthlyExpenses, 0)
        AS TotalExpenses,

    COALESCE(s.NetSales, 0)
        - COALESCE(r.Refunds, 0)
        - COALESCE(s.GrossCOGS, 0)
        + COALESCE(r.ReturnedCOGS, 0)
        - COALESCE(e.MonthlyExpenses, 0)
        AS OperatingProfit

FROM MonthList m

LEFT JOIN dbo.vw_MonthlySales s
    ON m.MonthStart = s.MonthStart

LEFT JOIN MonthlyReturns r
    ON m.MonthStart = r.MonthStart

LEFT JOIN dbo.vw_MonthlyExpenses e
    ON m.MonthStart = e.MonthStart;
GO


/*=======================================================
TEST ALL six views
=======================================================*/
USE NOVA_RETAIL;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_NAME IN
(
    'vw_SalesDetail',
    'vw_ReturnsDetail',
    'vw_ExpenseDetail',
    'vw_MonthlySales',
    'vw_MonthlyExpenses',
    'vw_MonthlyProfitability'
)
ORDER BY TABLE_NAME;

-- 1. Detailed sales
SELECT * FROM dbo.vw_SalesDetail;

-- 2. Returns
SELECT * FROM dbo.vw_ReturnsDetail;

-- 3. Expenses
SELECT * FROM dbo.vw_ExpenseDetail;

-- 4. Monthly sales
SELECT * FROM dbo.vw_MonthlySales
ORDER BY MonthStart;

-- 5. Monthly expenses
SELECT * FROM dbo.vw_MonthlyExpenses
ORDER BY MonthStart;

-- 6. Monthly profitability
SELECT * FROM dbo.vw_MonthlyProfitability
ORDER BY MonthStart;


/*=======================================================
 Annual financial reconciliation
=======================================================*/
USE NOVA_RETAIL;
GO

SELECT
    SUM(NetSales) AS TotalNetSales,
    SUM(Refunds) AS TotalRefunds,
    SUM(NetRevenue) AS TotalNetRevenue,
    SUM(NetCOGS) AS TotalNetCOGS,
    SUM(GrossProfit) AS TotalGrossProfit,
    SUM(TotalExpenses) AS TotalOperatingExpenses,
    SUM(OperatingProfit) AS TotalOperatingProfit
FROM dbo.vw_MonthlyProfitability;

--vIEW NOVA Retail FINANCIAL RESULTS.PNG

--our dataset is supposed to cover January–December 2025. However, our chart in powerBI displays January 2026.
--We need to investigate that before trusting the visualization.
USE NOVA_RETAIL;
GO

SELECT
    FinancialYear,
    FinancialMonth,
    MonthStart,
    NetRevenue,
    NetCOGS,
    GrossProfit,
    TotalExpenses,
    OperatingProfit
FROM dbo.vw_MonthlyProfitability
ORDER BY MonthStart;
--January 2026 has negative revenue and negative COGS. This could be caused by returns recorded in January 2026 rather than new sales.

USE NOVA_RETAIL;
GO
-- Check January 2026 sales
SELECT
    SalesID,
    TransactionID,
    SaleDate,
    Quantity,
    UnitPrice,
    DiscountAmount,
    (Quantity * UnitPrice) AS GrossSales
FROM dbo.FactSales
WHERE SaleDate >= '2026-01-01'
  AND SaleDate < '2026-02-01';


-- Check January 2026 returns
SELECT
    fr.ReturnID,
    fs.TransactionID,
    fs.SaleDate,
    fr.ReturnDate,
    p.ProductName,
    fr.ReturnQuantity,
    fr.RefundAmount
FROM dbo.FactSalesReturns fr
JOIN dbo.FactSales fs
    ON fr.SalesID = fs.SalesID
JOIN dbo.DimProducts p
    ON fs.ProductID = p.ProductID
WHERE fr.ReturnDate >= '2026-01-01'
  AND fr.ReturnDate < '2026-02-01';


-- Check January 2026 expenses
SELECT *
FROM dbo.FactExpenses
WHERE ExpenseDate >= '2026-01-01'
  AND ExpenseDate < '2026-02-01';

--Excellent! We found the explanation. Your SQL data is behaving correctly. 
--The January 2026 anomaly is caused by a customer return, not a new sale.


/*=======================================================
Calculate financial performance by store in SQL
=======================================================*/
SELECT
    StoreID,
    StoreName,

    SUM(GrossSales) AS GrossSales,
    SUM(DiscountAmount) AS TotalDiscounts,
    SUM(NetSales) AS NetSales,
    SUM(COGS) AS TotalCOGS,
    SUM(GrossProfit) AS GrossProfit

FROM dbo.vw_SalesDetail

GROUP BY
    StoreID,
    StoreName

ORDER BY
    NetSales DESC;

--Your previous Power BI dashboard showed:
--   Total Net Revenue: $537.10K
--   Total Gross Profit: $202.10K
--Your new SQL query gives:
-- Net Sales: $543K
-- Gross Profit: $204.50K
--My suspicion is that these differences are related to product returns and refunds.
SELECT
    SUM(RefundAmount) AS TotalRefunds,
    COUNT(*) AS TotalReturnRecords,
    SUM(ReturnQuantity) AS TotalReturnedQuantity
FROM dbo.vw_ReturnsDetail;
--This will help us determine whether the $5,900 revenue difference is explained by refunds.

