-- Join AdventureWorks orders and employees, then total sales by territory and product.
-- Run in local mode: pig -x local sales_analysis.pig

employees_raw = LOAD 'adventureworks/employees.csv'
USING PigStorage(',')
AS (
    EmployeeID:int,
    ManagerID:int,
    FirstName:chararray,
    LastName:chararray,
    FullName:chararray,
    JobTitle:chararray,
    OrganizationLevel:int,
    MaritalStatus:chararray,
    Gender:chararray,
    Territory:chararray,
    Country:chararray,
    group1:chararray
);

orders_raw = LOAD 'adventureworks/orders.csv'
USING PigStorage(',')
AS (
    SalesOrderID:int,
    SalesOrderDetailID:int,
    OrderDate:chararray,
    DueDate:chararray,
    ShipDate:chararray,
    EmployeeID:int,
    CustomerID:int,
    SubTotal:double,
    TaxAmt:double,
    Freight:double,
    TotalDue:double,
    ProductID:int,
    OrderQty:int,
    UnitPrice:double,
    UnitPriceDiscount:double,
    LineTotal:double
);

-- Rows without a numeric ID, such as a header row, are dropped.
employees_clean = FILTER employees_raw BY EmployeeID IS NOT NULL;
orders_clean = FILTER orders_raw BY SalesOrderID IS NOT NULL;

-- 1. Join, then group by territory (one group shown, because each group is large)
join_data = JOIN orders_clean BY (EmployeeID), employees_clean BY (EmployeeID);
grouped_territory = GROUP join_data BY employees_clean::Territory;
selected_territory = LIMIT grouped_territory 1;
DUMP selected_territory;

-- 2. Total sales for each product in each territory (first ten rows shown)
grouped_prod_terr = GROUP join_data BY (employees_clean::Territory, orders_clean::ProductID);
prod_terr_sales = FOREACH grouped_prod_terr GENERATE FLATTEN(group) AS (Territory, ProductID), SUM(join_data.orders_clean::LineTotal) AS ProductLineTotal;
prod_terr_sample = LIMIT prod_terr_sales 10;
DUMP prod_terr_sample;
