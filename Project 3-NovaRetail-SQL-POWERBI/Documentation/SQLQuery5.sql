
/*
=========================================================
PROJECT 3: NOVA RETAIL
MASTER DATABASE SCRIPT
SQL SERVER
Stage 1 — SQL database
=========================================================

Purpose:
1. Create database if it does not exist.
2. Create dimension and fact tables if missing.
3. Inspect database structure and relationships.
4. Inspect actual fact data.
5. Analyze financial performance.
6. Analyze expenses and sales.
7. Validate data coverage.

IMPORTANT:
- Does not delete existing tables.
- Does not delete existing records.
- Does not recreate existing objects.
=========================================================
*/


IF DB_ID('NOVA_RETAIL') IS NULL
BEGIN
    CREATE DATABASE NOVA_RETAIL;
END;
GO

USE NOVA_RETAIL;
GO

SET NOCOUNT ON;

SELECT DB_NAME() AS CurrentDatabase;


/*=======================================================
STEP 1: CREATE DIMENSION TABLES
=======================================================*/


-- 1. CUSTOMERS

IF OBJECT_ID('dbo.DimCustomers', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimCustomers
    (
        CustomerID INT IDENTITY(1,1) PRIMARY KEY,
        FirstName VARCHAR(50) NOT NULL,
        LastName VARCHAR(50) NOT NULL,
        Email VARCHAR(100),
        City VARCHAR(50),
        State VARCHAR(50),
        CustomerSegment VARCHAR(30),
        RegistrationDate DATE
    );
END;
GO


-- 2. PRODUCTS

IF OBJECT_ID('dbo.DimProducts', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimProducts
    (
        ProductID INT IDENTITY(1,1) PRIMARY KEY,
        ProductName VARCHAR(100) NOT NULL,
        Category VARCHAR(50),
        Brand VARCHAR(50),
        UnitCost DECIMAL(10,2) NOT NULL,
        SellingPrice DECIMAL(10,2) NOT NULL,
        IsActive BIT DEFAULT 1,

        CONSTRAINT CK_ProductCost
            CHECK (UnitCost >= 0),

        CONSTRAINT CK_ProductPrice
            CHECK (SellingPrice >= 0)
    );
END;
GO


-- 3. STORES

IF OBJECT_ID('dbo.DimStores', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimStores
    (
        StoreID INT IDENTITY(1,1) PRIMARY KEY,
        StoreName VARCHAR(100) NOT NULL,
        City VARCHAR(50),
        State VARCHAR(50),
        OpeningDate DATE
    );
END;
GO


-- 4. PAYMENT METHODS

IF OBJECT_ID('dbo.DimPaymentMethods', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimPaymentMethods
    (
        PaymentMethodID INT IDENTITY(1,1) PRIMARY KEY,
        PaymentMethodName VARCHAR(50) NOT NULL
    );
END;
GO


-- 5. EXPENSE CATEGORIES

IF OBJECT_ID('dbo.DimExpenseCategories', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimExpenseCategories
    (
        ExpenseCategoryID INT IDENTITY(1,1) PRIMARY KEY,
        CategoryName VARCHAR(100) NOT NULL,
        ExpenseType VARCHAR(30)
    );
END;
GO


/*=======================================================
STEP 2: CREATE FACT TABLES
=======================================================*/


-- 6. SALES

IF OBJECT_ID('dbo.FactSales', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FactSales
    (
        SalesID BIGINT IDENTITY(1,1) PRIMARY KEY,
        TransactionID VARCHAR(30) NOT NULL,
        CustomerID INT NOT NULL,
        ProductID INT NOT NULL,
        StoreID INT NOT NULL,
        PaymentMethodID INT NOT NULL,
        SaleDate DATE NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,
        DiscountAmount DECIMAL(10,2) DEFAULT 0,

        CONSTRAINT FK_Sales_Customers
            FOREIGN KEY (CustomerID)
            REFERENCES dbo.DimCustomers(CustomerID),

        CONSTRAINT FK_Sales_Products
            FOREIGN KEY (ProductID)
            REFERENCES dbo.DimProducts(ProductID),

        CONSTRAINT FK_Sales_Stores
            FOREIGN KEY (StoreID)
            REFERENCES dbo.DimStores(StoreID),

        CONSTRAINT FK_Sales_Payments
            FOREIGN KEY (PaymentMethodID)
            REFERENCES dbo.DimPaymentMethods(PaymentMethodID),

        CONSTRAINT CK_Sales_Quantity
            CHECK (Quantity > 0),

        CONSTRAINT CK_Sales_Price
            CHECK (UnitPrice >= 0),

        CONSTRAINT CK_Sales_Discount
            CHECK (DiscountAmount >= 0)
    );
END;
GO


-- 7. SALES RETURNS

IF OBJECT_ID('dbo.FactSalesReturns', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FactSalesReturns
    (
        ReturnID BIGINT IDENTITY(1,1) PRIMARY KEY,
        SalesID BIGINT NOT NULL,
        ReturnDate DATE NOT NULL,
        ReturnQuantity INT NOT NULL,
        RefundAmount DECIMAL(10,2) NOT NULL,
        ReturnReason VARCHAR(100),

        CONSTRAINT FK_Returns_Sales
            FOREIGN KEY (SalesID)
            REFERENCES dbo.FactSales(SalesID),

        CONSTRAINT CK_Return_Quantity
            CHECK (ReturnQuantity > 0),

        CONSTRAINT CK_Refund
            CHECK (RefundAmount >= 0)
    );
END;
GO


-- 8. OPERATING EXPENSES

IF OBJECT_ID('dbo.FactExpenses', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FactExpenses
    (
        ExpenseID BIGINT IDENTITY(1,1) PRIMARY KEY,
        StoreID INT NOT NULL,
        ExpenseCategoryID INT NOT NULL,
        ExpenseDate DATE NOT NULL,
        Description VARCHAR(200),
        Amount DECIMAL(12,2) NOT NULL,

        CONSTRAINT FK_Expenses_Stores
            FOREIGN KEY (StoreID)
            REFERENCES dbo.DimStores(StoreID),

        CONSTRAINT FK_Expenses_Categories
            FOREIGN KEY (ExpenseCategoryID)
            REFERENCES dbo.DimExpenseCategories(ExpenseCategoryID),

        CONSTRAINT CK_Expense_Amount
            CHECK (Amount >= 0)
    );
END;
GO


/*=======================================================
STEP 3: VERIFY DATABASE TABLES
=======================================================*/

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


/*=======================================================
STEP 4: INSPECT TABLE COLUMNS
=======================================================*/

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, ORDINAL_POSITION;


/*=======================================================
STEP 5: INSPECT FOREIGN KEY RELATIONSHIPS
=======================================================*/

SELECT
    fk.name AS ForeignKeyName,
    tp.name AS ParentTable,
    cp.name AS ParentColumn,
    tr.name AS ReferencedTable,
    cr.name AS ReferencedColumn

FROM sys.foreign_keys fk

JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id

JOIN sys.tables tp
    ON fkc.parent_object_id = tp.object_id

JOIN sys.columns cp
    ON fkc.parent_object_id = cp.object_id
    AND fkc.parent_column_id = cp.column_id

JOIN sys.tables tr
    ON fkc.referenced_object_id = tr.object_id

JOIN sys.columns cr
    ON fkc.referenced_object_id = cr.object_id
    AND fkc.referenced_column_id = cr.column_id

ORDER BY ParentTable, ForeignKeyName;


/*=======================================================
STEP 6: VERIFY PRIMARY KEYS
=======================================================*/

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME

FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE

WHERE CONSTRAINT_NAME IN
(
    SELECT CONSTRAINT_NAME
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_TYPE = 'PRIMARY KEY'
)

ORDER BY TABLE_NAME;


/*=======================================================
STEP 7: INSPECT DIMENSION RECORD COUNTS
=======================================================*/

SELECT 'Customers' AS TableName,
       COUNT(*) AS Total
FROM dbo.DimCustomers

UNION ALL

SELECT 'Products', COUNT(*)
FROM dbo.DimProducts

UNION ALL

SELECT 'Stores', COUNT(*)
FROM dbo.DimStores

UNION ALL

SELECT 'Payment Methods', COUNT(*)
FROM dbo.DimPaymentMethods

UNION ALL

SELECT 'Expense Categories', COUNT(*)
FROM dbo.DimExpenseCategories;


/*=======================================================
STEP 8: INSPECT FACT TABLE RECORD COUNTS
=======================================================*/

SELECT
    'FactSales' AS TableName,
    COUNT(*) AS TotalRecords
FROM dbo.FactSales

UNION ALL

SELECT
    'FactExpenses',
    COUNT(*)
FROM dbo.FactExpenses

UNION ALL

SELECT
    'FactSalesReturns',
    COUNT(*)
FROM dbo.FactSalesReturns;


/*=======================================================
STEP 9: INSPECT ACTUAL SALES TRANSACTIONS
=======================================================*/

SELECT TOP 20
    fs.SalesID,
    fs.TransactionID,
    fs.SaleDate,

    CONCAT(c.FirstName, ' ', c.LastName)
        AS CustomerName,

    p.ProductName,
    st.StoreName,
    pm.PaymentMethodName,

    fs.Quantity,
    fs.UnitPrice,
    fs.DiscountAmount,

    fs.Quantity * fs.UnitPrice AS GrossSales,

    fs.Quantity * fs.UnitPrice
        - fs.DiscountAmount AS NetSales

FROM dbo.FactSales fs

JOIN dbo.DimCustomers c
    ON fs.CustomerID = c.CustomerID

JOIN dbo.DimProducts p
    ON fs.ProductID = p.ProductID

JOIN dbo.DimStores st
    ON fs.StoreID = st.StoreID

JOIN dbo.DimPaymentMethods pm
    ON fs.PaymentMethodID = pm.PaymentMethodID

ORDER BY fs.SaleDate, fs.SalesID;


/*=======================================================
STEP 10: INSPECT ACTUAL EXPENSES
=======================================================*/

SELECT TOP 20
    fe.ExpenseID,
    fe.ExpenseDate,
    st.StoreName,
    ec.CategoryName,
    fe.Description,
    fe.Amount

FROM dbo.FactExpenses fe

JOIN dbo.DimStores st
    ON fe.StoreID = st.StoreID

JOIN dbo.DimExpenseCategories ec
    ON fe.ExpenseCategoryID = ec.ExpenseCategoryID

ORDER BY fe.ExpenseDate, fe.ExpenseID;


/*=======================================================
STEP 11: INSPECT ACTUAL SALES RETURNS
=======================================================*/

SELECT
    fr.ReturnID,
    fs.TransactionID,
    fs.SalesID,
    p.ProductName,
    fr.ReturnDate,
    fr.ReturnQuantity,
    fr.RefundAmount,
    fr.ReturnReason

FROM dbo.FactSalesReturns fr

JOIN dbo.FactSales fs
    ON fr.SalesID = fs.SalesID

JOIN dbo.DimProducts p
    ON fs.ProductID = p.ProductID

ORDER BY fr.ReturnDate;


/*=======================================================
STEP 12: FINANCIAL PERFORMANCE ANALYSIS
=======================================================*/

WITH Sales AS
(
    SELECT
        SUM(fs.Quantity * fs.UnitPrice)
            AS GrossSales,

        SUM(fs.DiscountAmount)
            AS Discounts,

        SUM(fs.Quantity * p.UnitCost)
            AS GrossCOGS --Cost of Goods Sold

    FROM dbo.FactSales fs

    JOIN dbo.DimProducts p
        ON fs.ProductID = p.ProductID
),

Returns AS
(
    SELECT
        SUM(fr.RefundAmount) AS Refunds,

        SUM(fr.ReturnQuantity * p.UnitCost)
            AS ReturnedCOGS

    FROM dbo.FactSalesReturns fr

    JOIN dbo.FactSales fs
        ON fr.SalesID = fs.SalesID

    JOIN dbo.DimProducts p
        ON fs.ProductID = p.ProductID
),

Expenses AS
(
    SELECT
        SUM(Amount) AS TotalExpenses

    FROM dbo.FactExpenses
)

SELECT
    s.GrossSales,
    s.Discounts,

    COALESCE(r.Refunds, 0) AS Refunds, --COALESCE	Replace missing expenses with zero

    s.GrossSales
        - s.Discounts
        - COALESCE(r.Refunds, 0)
        AS NetRevenue,

    s.GrossCOGS
        - COALESCE(r.ReturnedCOGS, 0)
        AS NetCOGS,

    s.GrossSales
        - s.Discounts
        - COALESCE(r.Refunds, 0)
        - s.GrossCOGS
        + COALESCE(r.ReturnedCOGS, 0)
        AS GrossProfit,

    COALESCE(e.TotalExpenses, 0)
        AS TotalExpenses,

    s.GrossSales
        - s.Discounts
        - COALESCE(r.Refunds, 0)
        - s.GrossCOGS
        + COALESCE(r.ReturnedCOGS, 0)
        - COALESCE(e.TotalExpenses, 0)
        AS OperatingProfit --Operating Profit	Gross profit minus operating expenses

FROM Sales s

CROSS JOIN Returns r
CROSS JOIN Expenses e;


/*=======================================================
STEP 13: EXPENSE ANALYSIS BY CATEGORY
=======================================================*/

SELECT
    ec.CategoryName,

    COUNT(fe.ExpenseID) AS NumberOfExpenses,

    SUM(fe.Amount) AS TotalExpenses,

    AVG(fe.Amount) AS AverageExpense

FROM dbo.FactExpenses fe

JOIN dbo.DimExpenseCategories ec
    ON fe.ExpenseCategoryID = ec.ExpenseCategoryID

GROUP BY ec.CategoryName

ORDER BY TotalExpenses DESC;


/*=======================================================
STEP 14: EXPENSE PERCENTAGE ANALYSIS
=======================================================*/

SELECT
    ec.CategoryName,

    SUM(fe.Amount) AS TotalExpenses,

    CAST
    (
        SUM(fe.Amount) * 100.0
        / NULLIF(SUM(SUM(fe.Amount)) OVER(), 0)

        AS DECIMAL(10,2)
    ) AS ExpensePercentage

FROM dbo.FactExpenses fe

JOIN dbo.DimExpenseCategories ec
    ON fe.ExpenseCategoryID = ec.ExpenseCategoryID

GROUP BY ec.CategoryName

ORDER BY TotalExpenses DESC;


/*=======================================================
STEP 15: EXPENSE COMPARISON ACROSS STORES
=======================================================*/

SELECT
    s.StoreName,
    s.City,

    COUNT(fe.ExpenseID) AS NumberOfExpenses,

    SUM(fe.Amount) AS TotalExpenses,

    AVG(fe.Amount) AS AverageExpense

FROM dbo.FactExpenses fe

JOIN dbo.DimStores s
    ON fe.StoreID = s.StoreID

GROUP BY
    s.StoreName,
    s.City

ORDER BY TotalExpenses DESC;


/*=======================================================
STEP 16: MONTHLY REVENUE ANALYSIS
=======================================================*/

SELECT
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

    SUM(Quantity * UnitPrice - DiscountAmount)
        AS NetRevenue

FROM dbo.FactSales

GROUP BY
    YEAR(SaleDate),
    MONTH(SaleDate)

ORDER BY
    SalesYear,
    SalesMonth;


/*=======================================================
STEP 17: MONTHLY PROFITABILITY ANALYSIS
=======================================================*/

WITH MonthlySales AS
(
    SELECT
        YEAR(fs.SaleDate) AS SalesYear,

        MONTH(fs.SaleDate) AS SalesMonth,

        SUM(
            fs.Quantity * fs.UnitPrice
            - fs.DiscountAmount
        ) AS NetSales,

        SUM(
            fs.Quantity * p.UnitCost
        ) AS COGS

    FROM dbo.FactSales fs

    JOIN dbo.DimProducts p
        ON fs.ProductID = p.ProductID

    GROUP BY
        YEAR(fs.SaleDate),
        MONTH(fs.SaleDate)
),

MonthlyReturns AS
(
    SELECT
        YEAR(fr.ReturnDate) AS ReturnYear,

        MONTH(fr.ReturnDate) AS ReturnMonth,

        SUM(fr.RefundAmount) AS Refunds,

        SUM(fr.ReturnQuantity * p.UnitCost)
            AS ReturnedCOGS

    FROM dbo.FactSalesReturns fr

    JOIN dbo.FactSales fs
        ON fr.SalesID = fs.SalesID

    JOIN dbo.DimProducts p
        ON fs.ProductID = p.ProductID

    GROUP BY
        YEAR(fr.ReturnDate),
        MONTH(fr.ReturnDate)
),

MonthlyExpenses AS
(
    SELECT
        YEAR(ExpenseDate) AS ExpenseYear,

        MONTH(ExpenseDate) AS ExpenseMonth,

        SUM(Amount) AS TotalExpenses

    FROM dbo.FactExpenses

    GROUP BY
        YEAR(ExpenseDate),
        MONTH(ExpenseDate)
)

SELECT
    s.SalesYear,
    s.SalesMonth,

    s.NetSales,

    COALESCE(r.Refunds, 0) AS Refunds,

    s.NetSales - COALESCE(r.Refunds, 0)
        AS NetRevenue,

    s.COGS - COALESCE(r.ReturnedCOGS, 0)
        AS NetCOGS,

    s.NetSales
        - COALESCE(r.Refunds, 0)
        - s.COGS
        + COALESCE(r.ReturnedCOGS, 0)
        AS GrossProfit,

    COALESCE(e.TotalExpenses, 0)
        AS TotalExpenses,

    s.NetSales
        - COALESCE(r.Refunds, 0)
        - s.COGS
        + COALESCE(r.ReturnedCOGS, 0)
        - COALESCE(e.TotalExpenses, 0)
        AS OperatingProfit

FROM MonthlySales s

LEFT JOIN MonthlyReturns r
    ON s.SalesYear = r.ReturnYear
    AND s.SalesMonth = r.ReturnMonth

LEFT JOIN MonthlyExpenses e
    ON s.SalesYear = e.ExpenseYear
    AND s.SalesMonth = e.ExpenseMonth

ORDER BY
    s.SalesYear,
    s.SalesMonth;


/*=======================================================
STEP 18: VALIDATE FACTEXPENSES DATE COVERAGE
=======================================================*/

SELECT
    COUNT(*) AS TotalRecords,

    MIN(ExpenseDate) AS FirstExpenseDate,

    MAX(ExpenseDate) AS LastExpenseDate,

    SUM(Amount) AS TotalExpenses

FROM dbo.FactExpenses;


/*=======================================================
STEP 19: MONTHLY EXPENSE COVERAGE
=======================================================*/

SELECT
    YEAR(ExpenseDate) AS ExpenseYear,

    MONTH(ExpenseDate) AS ExpenseMonth,

    COUNT(*) AS NumberOfExpenses,

    SUM(Amount) AS MonthlyExpenses

FROM dbo.FactExpenses

GROUP BY
    YEAR(ExpenseDate),
    MONTH(ExpenseDate)

ORDER BY
    ExpenseYear,
    ExpenseMonth;


/*=======================================================
STEP 20: BASIC DATA QUALITY CHECKS
=======================================================*/


-- Check missing or invalid sales values

SELECT
    COUNT(*) AS InvalidSalesRecords

FROM dbo.FactSales

WHERE Quantity <= 0
   OR UnitPrice < 0
   OR DiscountAmount < 0
   OR SaleDate IS NULL;


-- Check invalid expense values

SELECT
    COUNT(*) AS InvalidExpenseRecords

FROM dbo.FactExpenses

WHERE Amount < 0
   OR ExpenseDate IS NULL;


-- Check invalid returns

SELECT
    COUNT(*) AS InvalidReturnRecords

FROM dbo.FactSalesReturns

WHERE ReturnQuantity <= 0
   OR RefundAmount < 0
   OR ReturnDate IS NULL;


-- Check returns exceeding the original sale quantity

SELECT
    fr.SalesID,

    SUM(fr.ReturnQuantity) AS TotalReturned,

    fs.Quantity AS OriginalQuantity

FROM dbo.FactSalesReturns fr

JOIN dbo.FactSales fs
    ON fr.SalesID = fs.SalesID

GROUP BY
    fr.SalesID,
    fs.Quantity

HAVING SUM(fr.ReturnQuantity) > fs.Quantity;


/*=======================================================
END OF NOVA RETAIL MASTER SCRIPT
=======================================================*/

SELECT
    'NOVA_RETAIL MASTER SCRIPT COMPLETED'
    AS ExecutionStatus;

GO
