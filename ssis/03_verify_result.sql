-- Checks run in SQL Server Management Studio after the package finished.

-- Only the three required columns are present (46,555 rows)
SELECT SalesOrderID, OrderDate, Amount
FROM dbo.Result;

-- No row is at or below 1000 (expected: 0)
SELECT COUNT(*) AS RowsAtOrBelow1000
FROM dbo.Result
WHERE Amount <= 1000;

-- Row count and range (46,555 rows, 1000.26 to 187487.82)
SELECT COUNT(*) AS TotalRows, MIN(Amount) AS MinAmount, MAX(Amount) AS MaxAmount
FROM dbo.Result;

-- Column names and types
SELECT COLUMN_NAME, DATA_TYPE, NUMERIC_PRECISION, NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Result';
