USE NOVA_RETAIL;
GO

-- 1. STORES
-- INSERT INTO: add new records to an existing table
INSERT INTO DimStores
    (StoreName, City, State, OpeningDate)
VALUES
    ('Dallas Central', 'Dallas', 'Texas', '2020-01-15'),
    ('Houston Plaza', 'Houston', 'Texas', '2021-03-10'),
    ('Austin Market', 'Austin', 'Texas', '2022-06-20'),
    ('San Antonio Retail', 'San Antonio', 'Texas', '2021-09-05'),
    ('Fort Worth Outlet', 'Fort Worth', 'Texas', '2023-02-12');

-- 2. PAYMENT METHODS
INSERT INTO DimPaymentMethods
    (PaymentMethodName)
VALUES
    ('Credit Card'),
    ('Debit Card'),
    ('Cash'),
    ('PayPal'),
    ('Bank Transfer');

-- 3. EXPENSE CATEGORIES
INSERT INTO DimExpenseCategories
    (CategoryName, ExpenseType)
VALUES
    ('Rent', 'Operating'),
    ('Utilities', 'Operating'),
    ('Salaries', 'Operating'),
    ('Marketing', 'Operating'),
    ('Insurance', 'Operating'),
    ('Transportation', 'Operating'),
    ('Office Supplies', 'Operating'),
    ('Maintenance', 'Operating');

-- 4. PRODUCTS
INSERT INTO DimProducts
    (ProductName, Category, Brand, UnitCost,
     SellingPrice, IsActive)
VALUES
    ('Laptop Pro', 'Electronics', 'Dell', 600, 850, 1),
    ('Wireless Mouse', 'Accessories', 'Logitech', 10, 25, 1),
    ('Mechanical Keyboard', 'Accessories', 'Logitech', 30, 65, 1),
    ('Monitor 27 Inch', 'Electronics', 'Samsung', 150, 220, 1),
    ('Tablet 10 Inch', 'Electronics', 'Apple', 250, 400, 1),
    ('USB Flash Drive', 'Storage', 'SanDisk', 5, 15, 1),
    ('Headphones', 'Accessories', 'Sony', 35, 80, 1),
    ('Printer', 'Electronics', 'HP', 100, 160, 1),
    ('Webcam HD', 'Accessories', 'Logitech', 25, 55, 1),
    ('External SSD', 'Storage', 'Samsung', 70, 120, 1);

-- 5. CUSTOMERS
INSERT INTO DimCustomers
    (FirstName, LastName, Email, City, State,
     CustomerSegment, RegistrationDate)
VALUES
    ('John', 'Smith', 'john@example.com', 'Dallas',
     'Texas', 'Regular', '2025-01-10'),

    ('Mary', 'Johnson', 'mary@example.com', 'Houston',
     'Texas', 'Premium', '2025-01-15'),

    ('David', 'Brown', 'david@example.com', 'Austin',
     'Texas', 'Regular', '2025-02-01'),

    ('Sarah', 'Wilson', 'sarah@example.com', 'Dallas',
     'Texas', 'Premium', '2025-02-10'),

    ('Michael', 'Davis', 'michael@example.com', 'Houston',
     'Texas', 'Regular', '2025-02-15'),

    ('Emma', 'Taylor', 'emma@example.com', 'Austin',
     'Texas', 'Premium', '2025-03-01'),

    ('James', 'Anderson', 'james@example.com', 'San Antonio',
     'Texas', 'Regular', '2025-03-10'),

    ('Olivia', 'Thomas', 'olivia@example.com', 'Fort Worth',
     'Texas', 'Premium', '2025-03-15'),

    ('Daniel', 'Jackson', 'daniel@example.com', 'Dallas',
     'Texas', 'Regular', '2025-04-01'),

    ('Sophia', 'White', 'sophia@example.com', 'Houston',
     'Texas', 'Premium', '2025-04-10');
GO

USE NOVA_RETAIL;
GO

-------------- Generate 1,000 sales transactions FactSales-------------------------
WITH Numbers AS
(
    SELECT TOP (1000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)

INSERT INTO FactSales
(
    TransactionID,
    CustomerID,
    ProductID,
    StoreID,
    PaymentMethodID,
    SaleDate,
    Quantity,
    UnitPrice,
    DiscountAmount
)

SELECT
    CONCAT('TXN', RIGHT('000000' +
        CAST(n AS VARCHAR(6)), 6)),

    ((n - 1) % 10) + 1,

    p.ProductID,

    ((n - 1) % 5) + 1,

    ((n - 1) % 5) + 1,

    DATEADD(DAY, (n - 1) % 365,
        CAST('20250101' AS DATE)),

    ((n - 1) % 5) + 1,

    p.SellingPrice,

    CASE WHEN n % 5 = 0 THEN 10.00
         ELSE 0.00
    END

FROM Numbers n
JOIN DimProducts p
    ON p.ProductID = ((n - 1) % 10) + 1;
GO

---Verify your sales transactions
SELECT
    COUNT(*) AS TotalSales,
    SUM(Quantity) AS TotalUnitsSold,
    SUM(Quantity * UnitPrice)
        AS GrossSales,
    SUM(DiscountAmount)
        AS TotalDiscounts
FROM FactSales;

---Generate 1,000 sales records
WITH Numbers AS
(
    SELECT TOP (1000)
        ROW_NUMBER() OVER (
            ORDER BY (SELECT NULL)
        ) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)

INSERT INTO FactSales
(
    TransactionID,
    CustomerID,
    ProductID,
    StoreID,
    PaymentMethodID,
    SaleDate,
    Quantity,
    UnitPrice,
    DiscountAmount
)

SELECT
    CONCAT('TXN', RIGHT('000000' +
        CAST(n.n AS VARCHAR(6)), 6)),

    ((n.n - 1) % 10) + 1,
    p.ProductID,
    ((n.n - 1) % 5) + 1,
    ((n.n - 1) % 5) + 1,

    DATEADD(DAY, (n.n - 1) % 365,
        CAST('20250101' AS DATE)),

    ((n.n - 1) % 5) + 1,
    p.SellingPrice,

    CASE
        WHEN n.n % 5 = 0 THEN 10.00
        ELSE 0.00
    END

FROM Numbers n
JOIN DimProducts p
    ON p.ProductID = ((n.n - 1) % 10) + 1;
GO
---Verify the results
SELECT
    COUNT(*) AS TotalSales,
    SUM(Quantity) AS TotalUnitsSold,
    SUM(Quantity * UnitPrice) AS GrossSales,
    SUM(DiscountAmount) AS TotalDiscounts
FROM FactSales;

---Reset FactSales due to errors
USE NOVA_RETAIL;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Remove dependent returns first
    DELETE FROM FactSalesReturns;

    -- Clear existing sales
    DELETE FROM FactSales;

    -- Generate exactly 1,000 transaction numbers
    ;WITH Numbers AS
    (
        SELECT TOP (1000)
            ROW_NUMBER() OVER (
                ORDER BY (SELECT NULL)
            ) AS n
        FROM sys.all_objects a
        CROSS JOIN sys.all_objects b
    )

    INSERT INTO FactSales
    (
        TransactionID,
        CustomerID,
        ProductID,
        StoreID,
        PaymentMethodID,
        SaleDate,
        Quantity,
        UnitPrice,
        DiscountAmount
    )
    SELECT
        CONCAT(
            'TXN',
            RIGHT('000000' + CAST(n.n AS VARCHAR(6)), 6)
        ),
        ((n.n - 1) % 10) + 1,
        p.ProductID,
        ((n.n - 1) % 5) + 1,
        ((n.n - 1) % 5) + 1,
        DATEADD(DAY, (n.n - 1) % 365, '20250101'),
        ((n.n - 1) % 5) + 1,
        p.SellingPrice,
        CASE
            WHEN n.n % 5 = 0 THEN 10.00
            ELSE 0.00
        END
    FROM Numbers n
    INNER JOIN DimProducts p
        ON p.ProductID = ((n.n - 1) % 10) + 1;

    IF @@ROWCOUNT <> 1000
        THROW 50001, 'Expected exactly 1000 sales records.', 1;

    COMMIT TRANSACTION;

    PRINT 'Successfully generated 1000 sales transactions.';

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;
GO

SELECT
    COUNT(*) AS TotalSales,
    COUNT(DISTINCT TransactionID) AS UniqueTransactions,
    SUM(Quantity) AS TotalUnitsSold,
    SUM(Quantity * UnitPrice) AS GrossSales,
    SUM(DiscountAmount) AS TotalDiscounts
FROM FactSales;


-------------- Generate 1,000 FactExpenses-------------------------
USE NOVA_RETAIL;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DELETE FROM FactExpenses;

    ;WITH Numbers AS
    (
        SELECT TOP (200)
            ROW_NUMBER() OVER (
                ORDER BY (SELECT NULL)
            ) AS n
        FROM sys.all_objects a
        CROSS JOIN sys.all_objects b
    )

    INSERT INTO FactExpenses
    (
        StoreID,
        ExpenseCategoryID,
        ExpenseDate,
        Description,
        Amount
    )

    SELECT
        ((n.n - 1) % 5) + 1,
        ((n.n - 1) % 8) + 1,

        DATEADD(
            DAY,
            (n.n - 1) % 365,
            CAST('20250101' AS DATE)
        ),

        CONCAT('Operating expense ', n.n),

        CASE
            WHEN n.n % 8 = 1 THEN 2500.00
            WHEN n.n % 8 = 2 THEN 450.00
            WHEN n.n % 8 = 3 THEN 3200.00
            WHEN n.n % 8 = 4 THEN 800.00
            WHEN n.n % 8 = 5 THEN 600.00
            WHEN n.n % 8 = 6 THEN 350.00
            WHEN n.n % 8 = 7 THEN 150.00
            ELSE 500.00
        END

    FROM Numbers n;

    IF @@ROWCOUNT <> 200
        THROW 50002, 'Expected exactly 200 expense records.', 1;

    COMMIT TRANSACTION;

    PRINT '200 expense records successfully generated.';

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;
GO
---Verify your expenses
SELECT
    COUNT(*) AS TotalExpenses,
    SUM(Amount) AS TotalExpenseAmount,
    AVG(Amount) AS AverageExpense
FROM FactExpenses;

-------------- Generate 1,000 sales returns-------------------------
USE NOVA_RETAIL;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DELETE FROM FactSalesReturns;

    ;WITH RankedSales AS
    (
        SELECT
            SalesID,
            SaleDate,
            Quantity,
            UnitPrice,
            DiscountAmount,

            ROW_NUMBER() OVER (
                ORDER BY SalesID
            ) AS rn

        FROM FactSales
    )

    INSERT INTO FactSalesReturns
    (
        SalesID,
        ReturnDate,
        ReturnQuantity,
        RefundAmount,
        ReturnReason
    )

    SELECT
        SalesID,

        DATEADD(DAY, 7, SaleDate),

        1,

        UnitPrice -
        (DiscountAmount / NULLIF(Quantity, 0)),

        CASE
            WHEN rn % 3 = 0 THEN 'Damaged Product'
            WHEN rn % 3 = 1 THEN 'Customer Changed Mind'
            ELSE 'Defective Product'
        END

    FROM RankedSales
    WHERE rn % 20 = 0;

    IF @@ROWCOUNT <> 50
        THROW 50003, 'Expected exactly 50 returns.', 1;

    COMMIT TRANSACTION;

    PRINT '50 sales returns successfully generated.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
---verify your returns
SELECT
    COUNT(*) AS TotalReturns,
    SUM(ReturnQuantity) AS UnitsReturned,
    SUM(RefundAmount) AS TotalRefunds
FROM FactSalesReturns;

--------Extend FactExpenses to 365 records so that all 12 months of NOVA RETAIL have expense data     -------


USE NOVA_RETAIL;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Verify the existing dataset
    DECLARE @ExistingRows INT;

    SELECT @ExistingRows = COUNT(*)
    FROM dbo.FactExpenses;

    IF @ExistingRows <> 200
        THROW 50001, 'Expected exactly 200 existing expenses.', 1;

    -- Generate 165 additional expenses
    ;WITH Numbers AS
    (
        SELECT TOP (165)
            ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
        FROM sys.all_objects a
        CROSS JOIN sys.all_objects b
    ),
    Stores AS
    (
        SELECT
            StoreID,
            ROW_NUMBER() OVER (ORDER BY StoreID) AS rn,
            COUNT(*) OVER () AS TotalStores
        FROM dbo.DimStores
    ),
    Categories AS
    (
        SELECT
            ExpenseCategoryID,
            CategoryName,
            ROW_NUMBER() OVER (ORDER BY ExpenseCategoryID) AS rn,
            COUNT(*) OVER () AS TotalCategories
        FROM dbo.DimExpenseCategories
    )
    INSERT INTO dbo.FactExpenses
    (
        StoreID,
        ExpenseCategoryID,
        ExpenseDate,
        Description,
        Amount
    )
    SELECT
        S.StoreID,
        C.ExpenseCategoryID,

        DATEADD(DAY, N.n - 1, CAST('2025-07-20' AS DATE)),

        CONCAT(
            'Operating expense - ',
            C.CategoryName,
            ' - Record ',
            N.n
        ),

        CAST(
            CASE LOWER(LTRIM(RTRIM(C.CategoryName)))
                WHEN 'salaries' THEN 3200
                WHEN 'rent' THEN 2500
                WHEN 'marketing' THEN 800
                WHEN 'insurance' THEN 600
                WHEN 'maintenance' THEN 500
                WHEN 'utilities' THEN 450
                WHEN 'transportation' THEN 350
                WHEN 'office supplies' THEN 150
                ELSE 250
            END * (0.90 + (N.n % 5) * 0.05)
            AS DECIMAL(12,2)
        )

    FROM Numbers N

    INNER JOIN Stores S
        ON S.rn = ((N.n - 1) % S.TotalStores) + 1

    INNER JOIN Categories C
        ON C.rn = ((N.n - 1) % C.TotalCategories) + 1;

    -- Verify final record count and date range
    IF (SELECT COUNT(*) FROM dbo.FactExpenses) <> 365
        THROW 50002, 'Final expense count is not 365.', 1;

    IF (SELECT MAX(ExpenseDate) FROM dbo.FactExpenses)
       <> CAST('2025-12-31' AS DATE)
        THROW 50003, 'Final expense date is incorrect.', 1;

    COMMIT TRANSACTION;

    PRINT 'SUCCESS: 165 expenses inserted.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

--------------------------------------------------------------------------------
----------------------DONE DATA ALL RECORDED--------------------------------
--------------------------------------------------------------------------
