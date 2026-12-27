-- Create the AdventureWorks tables in Hive and load the CSV files.
-- Run once: a second run would load the rows again.
-- Amounts need an explicit scale. A plain DECIMAL means DECIMAL(10,0), which rounds to whole numbers.

CREATE DATABASE IF NOT EXISTS adventureworks;
USE adventureworks;

CREATE TABLE orders (
  SalesOrderID INT, SalesOrderDetailID INT,
  OrderDate STRING, DueDate STRING, ShipDate STRING,
  EmployeeID INT, CustomerID INT,
  SubTotal DECIMAL(18,6), TaxAmt DECIMAL(18,6),
  Freight DECIMAL(18,6), TotalDue DECIMAL(18,6),
  ProductID INT, OrderQty INT,
  UnitPrice DECIMAL(18,6), UnitPriceDiscount DECIMAL(18,6),
  LineTotal DECIMAL(18,6)
)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

CREATE TABLE employees (
  EmployeeID INT, ManagerID INT,
  FirstName STRING, LastName STRING, FullName STRING,
  JobTitle STRING, OrganizationLevel INT,
  MaritalStatus STRING, Gender STRING,
  Territory STRING, Country STRING, group1 STRING
)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH 'adventureworks/orders.csv' INTO TABLE orders;
LOAD DATA LOCAL INPATH 'adventureworks/employees.csv' INTO TABLE employees;
