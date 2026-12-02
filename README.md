# Online Food Ordering System

**ADBMS Project | PostgreSQL + MongoDB**

| | |
|---|---|
| **Student** | Sheetal |
| **Program** | MCA (AI & ML), 1st Year |
| **Roll No.** | 2601940062 |
| **University** | K.R. Mangalam University |

## About the Project

A database system to manage restaurants, food items, customers, orders, payments and deliveries. The core transactional data is stored in a normalised (3NF) **PostgreSQL** schema of eight tables, while the flexible food menu is also demonstrated in **MongoDB**. The project uses indexes to speed up food and restaurant search and generates restaurant-wise sales reports.

## Modules

- Restaurant management
- Food menu management
- Customer registration
- Order placement
- Payment and delivery tracking

## ADBMS Concepts Covered

- Relational design with PK, FK, UNIQUE, NOT NULL and CHECK constraints (3NF)
- ER diagram and relational schema
- SQL joins, aggregation, sub-queries, `LEFT JOIN`, window function `RANK()`
- View, function and trigger
- Menu storage in MongoDB (documents, `$unwind`, `$group`, text search)
- Indexes for food and restaurant search, with query performance comparison
- Restaurant-wise sales report

## Database Tables

`CUSTOMER`, `RESTAURANT`, `FOOD_ITEM`, `CATEGORY`, `ORDERS`, `ORDER_ITEM`, `PAYMENT`, `DELIVERY`

![ER Diagram](ER_Diagram.drawio.png)

## Repository Structure

```
Online_Food_Ordering_System/
├── Online_Food_Ordering_System_Report.pdf    # Full project report
├── ER_Diagram.drawio.png                     # ER diagram
├── Food_Ordering_SQL_Script.sql              # Tables, sample data, indexes, view, function, trigger, queries
├── Food_Ordering_Performance_Queries.sql     # Index vs no-index performance test
├── Food_Ordering_MongoDB_Demo.js             # MongoDB menu demonstration
└── MongoDB_Screenshots/                      # MongoDB output screenshots
```

## How to Run

### PostgreSQL

```bash
createdb foodorder
psql -d foodorder -f Food_Ordering_SQL_Script.sql
psql -d foodorder -f Food_Ordering_Performance_Queries.sql
```

(You can also open the `.sql` files in pgAdmin and run them.)

### MongoDB

```bash
mongosh < Food_Ordering_MongoDB_Demo.js
```

(Or paste the commands into mongosh / MongoDB Compass.)

## Sample Output: Restaurant-wise Sales Report

Only delivered orders are counted as sales.

| restaurant_name | total_orders | items_sold | total_sales | avg_order_value |
|---|---|---|---|---|
| Spice Junction | 3 | 16 | 2470.00 | 823.33 |
| Biryani Darbar | 2 | 10 | 1480.00 | 740.00 |
| Pizza Pavilion | 2 | 6 | 1464.00 | 732.00 |
| Sweet Tooth Cafe | 2 | 8 | 980.00 | 490.00 |
| Dragon Wok | 1 | 3 | 600.00 | 600.00 |

## Index Performance Comparison

Tested on a synthetic dataset of 2,000 restaurants, 300,000 food items, 200,000 orders and 600,000 order items. The test was executed with SQLite; the same `CREATE INDEX` statements and queries work in PostgreSQL (use `EXPLAIN ANALYZE` to compare).

| Query | Without index (ms) | With index (ms) | Speed-up |
|---|---|---|---|
| Search food by name | 11.67 | 0.0017 | 6824.8x |
| Menu of one restaurant (price filter) | 10.002 | 0.0333 | 300.7x |
| Restaurant search by city + cuisine | 0.114 | 0.0311 | 3.7x |
| Sales report of one restaurant | 289.318 | 0.0811 | 3568.2x |

## Tools Used

PostgreSQL, pgAdmin, MongoDB, mongosh / MongoDB Compass, Graphviz

## Notes

- The sample data has 5 restaurants, 24 food items, 8 customers and 14 orders.
- The sample data and table-creation script were verified in SQLite; run the full script in PostgreSQL to see all outputs.
