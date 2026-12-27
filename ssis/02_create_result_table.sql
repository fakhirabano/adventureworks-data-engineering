-- Destination table for the SSIS data flow.
CREATE TABLE [dbo].[Result] (
    [SalesOrderID] INT,
    [OrderDate]    DATETIME,
    [Amount]       NUMERIC(10,2)
);
