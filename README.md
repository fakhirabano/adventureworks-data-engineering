# AdventureWorks Data Engineering

Two data engineering exercises on Microsoft's AdventureWorks sample data: **sales analysis in Hive and Pig**, and an **SSIS pipeline** that combines, filters and loads order data into SQL Server.

Coursework for the Big Data course, Applied AI Solutions Development, George Brown Polytechnic, November 2026.

![SSIS data flow with every step successful and 46,555 rows loaded](images/ssis-data-flow.png)

## My role

These were set as group assignments, and I carried out the work from start to finish:

- Wrote and ran the Hive queries and the Pig script
- Designed, built and tested the SSIS package
- Wrote the SQL checks and prepared both reports

## 1. SSIS pipeline

The package reads two tables from `AdventureWorks2022`, gives them the same structure, and loads only amounts over 1,000 into a new table.

```mermaid
flowchart LR
    A[SalesOrderHeader<br/>31,465 rows] --> B[Derived Column<br/>TotalDue to Amount]
    C[SalesOrderDetail<br/>121,317 rows] --> D[Derived Column<br/>LineTotal to Amount]
    B --> E[Union All<br/>152,782 rows]
    D --> E
    E --> F[Conditional Split<br/>Amount > 1000]
    F --> G[(dbo.Result<br/>46,555 rows)]
```

- **Extract:** each source query selects only the columns it needs.
- **Transform:** `(DT_NUMERIC,10,2)` casts give both streams the same `Amount` type.
- **Filter:** a Conditional Split passes on rows where `Amount > 1000`.
- **Verify:** SQL checks found 0 rows at or below 1,000. Loaded amounts run from 1,000.26 to 187,487.82.

![SQL check showing 46,555 rows and the minimum and maximum amounts](images/sql-verification.png)

`dbo.Result` holds both order totals and order line totals, as the exercise required. Adding up `Amount` would therefore count some sales twice.

## 2. Hive and Pig analysis

Orders are joined to the sales employees who handled them, then summarized.

**Sales by territory (Hive)**

| Territory | Order lines | Sales |
|---|---:|---:|
| Southwest | 11,652 | 16,794,012.98 |
| Central | 7,825 | 10,065,803.54 |
| Canada | 7,721 | 9,535,865.57 |
| Northwest | 6,204 | 9,367,593.63 |
| Northeast | 7,069 | 9,293,903.00 |
| United Kingdom | 6,738 | 8,503,338.65 |
| Southeast | 5,417 | 7,171,012.75 |
| France | 3,419 | 4,509,888.93 |
| No territory (`NULL`) | 1,623 | 1,997,407.49 |
| Germany | 1,783 | 1,827,066.71 |
| Australia | 1,468 | 1,421,810.92 |

Southwest leads on both order lines and sales. The `NULL` group belongs to sales managers, who have no territory in the employee data.

**Top five products by sales (Hive)**

| Product ID | Sales |
|---:|---:|
| 782 | 3,105,726.66 |
| 783 | 2,646,352.67 |
| 779 | 2,354,215.23 |
| 780 | 2,181,044.29 |
| 781 | 2,133,156.84 |

### A data type problem, found and fixed

The first version of the `orders` table declared `LineTotal` as `DECIMAL` with no size. Hive reads that as `DECIMAL(10,0)`, so it rounded every order line to a whole number before adding them up.

The Hive totals had no cents while the Pig results did, which pointed to the table definition. I reloaded the data with `DECIMAL(18,6)`. The order counts and rankings stayed the same, and territory totals moved by up to 171.02. The tables above show the corrected figures.

The Pig script repeats the join and calculates sales for each product within each territory.

## Repository contents

```
hive/
  create_tables.hql            Table definitions and data load
  sales_analysis.hql           Territory totals and top products
pig/
  sales_analysis.pig           Load, clean, join and group
ssis/
  Package.dtsx                 The SSIS package
  01_source_queries.sql        Source queries
  02_create_result_table.sql   Destination table
  03_verify_result.sql         Checks after the load
images/                        Pipeline and result screenshots
```

## Run the SSIS package

You need SQL Server with `AdventureWorks2022` restored, and Visual Studio with the SQL Server Integration Services extension.

1. Run `ssis/02_create_result_table.sql` in the `AdventureWorks2022` database.
2. Add `ssis/Package.dtsx` to an Integration Services project.
3. Edit the connection manager to point to your server. It is set to `localhost\SQLEXPRESS` with Windows sign-in.
4. Run the package, then run `ssis/03_verify_result.sql`.

Empty `dbo.Result` before running the package again, because each run adds rows.

## Data

The SSIS exercise uses Microsoft's [AdventureWorks sample database](https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure). The Hive and Pig exercise uses order and employee CSV files supplied with the course, which are not included. To run the scripts, put both files in a folder named `adventureworks`, then run `hive/create_tables.hql` once before `hive/sales_analysis.hql`.

## Use of AI tools

I used AI tools to help fix queries, resolve errors and work through problems in the pipeline, and to prepare this documentation. I reviewed the results and take responsibility for my contributions.
