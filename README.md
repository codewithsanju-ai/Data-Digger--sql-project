# 🛒 Customer Order & Inventory Management System

> A beginner-friendly SQL database project for managing customers,
> orders, products, and order details.\
> Built to practise relational database design, CRUD operations,
> filtering, aggregate functions, grouping, sorting, and foreign-key
> relationships.

------------------------------------------------------------------------

## 📌 Project Overview

The **Customer Order & Inventory Management System** stores and manages
information about:

-   👤 **Customers** --- customer details such as name, email, and
    address.
-   🧾 **Orders** --- order dates, customer references, and total
    amounts.
-   📦 **Products** --- product names, prices, and available stock.
-   🛍️ **Order Details** --- products included in each order,
    quantities, and subtotals.

The four tables are connected through **Primary Keys (PK)** and
**Foreign Keys (FK)** to maintain relationships and data integrity.

## 🎯 Project Objectives

-   Create relational tables with primary and foreign keys.
-   Insert sample records into multiple related tables.
-   Practise `SELECT`, `UPDATE`, and `DELETE`.
-   Filter records using `WHERE` and `BETWEEN`.
-   Sort results using `ORDER BY`.
-   Perform calculations using `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
-   Analyse data using `COUNT()`, `GROUP BY`, and `LIMIT`.
-   Retrieve recent orders using date conditions.

## 🧰 Technologies Used

  -----------------------------------------------------------------------
  Technology                          Purpose
  ----------------------------------- -----------------------------------
  🗄️ SQL                              Database creation and management

  🐬 MySQL-compatible syntax          Queries, date intervals, and
                                      relational constraints

  🔑 Primary Key                      Uniquely identifies each record

  🔗 Foreign Key                      Connects related tables
  -----------------------------------------------------------------------

> **Note:** The recent-orders query uses MySQL-style syntax:
> `CURRENT_DATE - INTERVAL 30 DAY`.

------------------------------------------------------------------------

## 🗂️ Database Structure

The project contains four tables:

  -----------------------------------------------------------------------
  Table                   Primary Key             Important Columns
  ----------------------- ----------------------- -----------------------
  `Customers`             `customerID`            `Name`, `Email`,
                                                  `Address`

  `Orders`                `OrderID`               `customerID`,
                                                  `OrderDate`,
                                                  `TotalAmount`

  `Products`              `ProductID`             `ProductName`, `Price`,
                                                  `Stock`

  `OrderDetails`          `OrderDetailID`         `OrderID`, `ProductID`,
                                                  `Quantity`, `SubTotal`
  -----------------------------------------------------------------------

## 🔗 Entity Relationship Diagram (ERD)

``` mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--o{ OrderDetails : contains
    Products ||--o{ OrderDetails : appears_in

    Customers {
        INT customerID PK
        VARCHAR Name
        VARCHAR Email
        VARCHAR Address
    }

    Orders {
        INT OrderID PK
        INT customerID FK
        DATE OrderDate
        INT TotalAmount
    }

    Products {
        INT ProductID PK
        VARCHAR ProductName
        DECIMAL Price
        INT Stock
    }

    OrderDetails {
        INT OrderDetailID PK
        INT OrderID FK
        INT ProductID FK
        INT Quantity
        DECIMAL SubTotal
    }
```

### ➡️ Relationship Explanation

-   One customer can place multiple orders.
-   Each order belongs to one customer.
-   One order can contain multiple order-detail records.
-   One product can appear in multiple order-detail records.
-   `OrderDetails` connects `Orders` and `Products`, creating a
    many-to-many relationship between them.

------------------------------------------------------------------------

## 🔄 Project Workflow

``` mermaid
flowchart TD
    A([🚀 Start]) --> B[Create Customers Table]
    B --> C[Insert and Manage Customer Records]
    C --> D[Create Orders Table]
    D --> E[Insert and Manage Order Records]
    E --> F[Create Products Table]
    F --> G[Insert and Manage Product Records]
    G --> H[Create OrderDetails Table]
    H --> I[Insert Order Detail Records]
    I --> J[Run SELECT and Filtering Queries]
    J --> K[Run Aggregate and Grouping Queries]
    K --> L[Analyse Results]
    L --> M([✅ End])
```

## 🧪 SQL Operations Practised

  -----------------------------------------------------------------------
  Operation / Function                How it is used in this project
  ----------------------------------- -----------------------------------
  `CREATE TABLE`                      Creates the four database tables

  `INSERT INTO`                       Adds customer, order, product, and
                                      order-detail records

  `SELECT`                            Retrieves records from tables

  `WHERE`                             Filters customers, orders, and
                                      products

  `UPDATE`                            Changes a customer address, order
                                      amount, and product price

  `DELETE`                            Removes selected customer, order,
                                      and out-of-stock product records

  `ORDER BY`                          Sorts products by price

  `BETWEEN`                           Finds products within a price range

  `CURRENT_DATE` and `INTERVAL`       Filters orders from the last 30
                                      days

  `MAX()` and `MIN()`                 Finds the highest and lowest values

  `AVG()`                             Calculates the average order amount

  `SUM()`                             Calculates a total from
                                      order-detail data

  `COUNT()`                           Counts matching order-detail
                                      records

  `GROUP BY`                          Groups quantities by product

  `LIMIT`                             Returns only the top three grouped
                                      results
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 📊 Sample Analysis Performed

### 👥 Customer Management

-   Inserted 10 sample customers.
-   Updated Rahul's address to `Ujjain`.
-   Deleted the customer whose ID is `6`.
-   Practised searching for a customer by name.

### 🧾 Order Analysis

-   Inserted 10 sample orders.
-   Retrieved orders for customer ID `1`.
-   Updated order `106` to an amount of `5500`.
-   Deleted order `109`.
-   Filtered orders placed within the last 30 days.
-   Calculated the highest, lowest, and average order amounts.

### 📦 Product Analysis

-   Inserted 10 sample products.
-   Displayed products from highest to lowest price.
-   Updated the price of product `10` to `2350`.
-   Deleted products with zero stock.
-   Filtered products priced between `500` and `2000`.
-   Calculated the highest and lowest product prices.

### 🛍️ Order Detail Analysis

-   Inserted six order-detail records.
-   Retrieved details for order `101`.
-   Calculated a revenue-style total using `SUM()`.
-   Found the top three products by total quantity.
-   Counted how many order-detail records contain product `1`.

------------------------------------------------------------------------

## ▶️ How to Run the Project

1.  Install and open a MySQL-compatible database tool, such as MySQL
    Workbench.

2.  Create or select a database:

    ``` sql
    CREATE DATABASE OrderManagement;
    USE OrderManagement;
    ```

3.  Run the table creation and insertion queries in dependency order:

    -   `Customers`
    -   `Orders`
    -   `Products`
    -   `OrderDetails`

4.  Run the `UPDATE`, `DELETE`, and analysis queries.

5.  Use `SELECT * FROM table_name;` to inspect the results.

### ⚠️ Important Execution Notes

-   Create the parent tables before their dependent tables. `Orders`
    depends on `Customers`; `OrderDetails` depends on both `Orders` and
    `Products`.
-   Run the `Customers` deletion and `Orders` deletion before inserting
    dependent records, or ensure the relevant foreign-key records exist.
-   The query `SELECT * FROM Customers WHERE Name = 'Alice';` returns no
    rows with the supplied sample data because Alice is not one of the
    inserted customers.
-   The script deletes products with `Stock = 0`. Run this deletion
    before inserting order details if you later add order details for
    those products.
-   Re-running the `CREATE TABLE` and `INSERT` statements without
    resetting the database will cause table-exists or
    duplicate-primary-key errors.

## 🧠 Learning Notes & Possible Improvements

1.  **Use `DECIMAL` for money:** `Orders.TotalAmount` is currently
    `INT`. Consider `DECIMAL(10,2)` if amounts may include paise.

2.  **Check the revenue calculation:** The current query is:

    ``` sql
    SELECT SUM(Quantity * SubTotal) AS TotalRevenue
    FROM OrderDetails;
    ```

    This is correct only if `SubTotal` represents a per-unit amount. If
    `SubTotal` already represents the full line amount
    (`Quantity × Unit Price`), use `SUM(SubTotal)` instead to avoid
    multiplying the quantity twice.

3.  **Improve data validation:** Add suitable `NOT NULL`, `CHECK`, and
    `UNIQUE` constraints where appropriate.

4.  **Use transactions:** Consider `START TRANSACTION`, `COMMIT`, and
    `ROLLBACK` when performing multiple related changes.

5.  **Add more analysis:** Practise `JOIN`, `LEFT JOIN`, subqueries, and
    views to create customer-wise and product-wise reports.

## 📁 Suggested Project Files

``` text
Customer-Order-Management/
│
├── README.md
└── order_management.sql
```

## 👨‍💻 Author

**Sanjay Kushwaha**

*SQL Learner \| Data Science & Data Analysis Enthusiast*

------------------------------------------------------------------------

⭐ If you find this project useful, keep practising and expand it with
JOIN queries, reports, and more advanced SQL concepts.
