-- Sales analysis on the AdventureWorks orders and employees tables in Hive.

USE adventureworks;

-- Run small jobs in-process on a single virtual machine.
SET hive.exec.mode.local.auto=true;
SET mapreduce.framework.name=local;
SET io.sort.mb=25;

-- 1. Order lines and sales by territory
--    COUNT(SalesOrderID) counts order lines, because each row is one line of an order.
SELECT e.Territory, COUNT(o.SalesOrderID) AS TotalOrders, ROUND(SUM(o.LineTotal), 2) AS TotalSales
FROM orders o
JOIN employees e ON (o.EmployeeID = e.EmployeeID)
GROUP BY e.Territory;

-- 2. Top five products by sales
SELECT ProductID, ROUND(SUM(LineTotal), 2) AS TotalSalesAmount
FROM orders
GROUP BY ProductID
ORDER BY TotalSalesAmount DESC
LIMIT 5;
