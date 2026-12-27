-- Queries used by the two OLE DB Sources in the SSIS data flow (AdventureWorks2022).

-- SRC SalesOrderHeader
SELECT SalesOrderID, OrderDate, TotalDue
FROM Sales.SalesOrderHeader;

-- SRC SalesOrderDetail
SELECT SalesOrderID, ModifiedDate AS OrderDate, LineTotal
FROM Sales.SalesOrderDetail;
