# Performance Tuning & Index Optimization

## 1. Overview

This document describes the performance tuning and index optimization activities performed on the RetailOps database using MySQL 8.4.

The objective is to understand query execution plans, evaluate index effectiveness, and improve database query efficiency.

## 2. Performance Analysis Tools

The following MySQL commands were used:

- `EXPLAIN` – to inspect query execution plans.
- `EXPLAIN ANALYZE` – to inspect actual query execution.
- `SHOW INDEX` – to inspect existing indexes.
- `ANALYZE TABLE` – to refresh table statistics.

## 3. Index Optimization

### 3.1 Existing Indexes

The `products` table initially contained the following indexes:

| Index Name | Column | Purpose |
|---|---|---|
| PRIMARY | product_id | Primary key |
| sku | sku | Unique product identification |
| fk_products_categories | category_id | Category relationship |
| fk_products_suppliers | supplier_id | Supplier relationship |
| idx_products_selling_price | selling_price | Price filtering |
| idx_products_status_price | status, selling_price | Combined filtering |

### 3.2 Single-Column Index Testing

An index was created on `selling_price`:

```sql
CREATE INDEX idx_products_selling_price
ON products (selling_price);
```

Query tested:

```sql
EXPLAIN
SELECT product_id, product_name, selling_price
FROM products
WHERE selling_price > 5000000;
```

Result:
- Access type: `range`
- Index used: `idx_products_selling_price`
- Estimated rows: 82

Before the index was created, the execution plan showed a full table scan with an estimated 500 rows.

### 3.3 Composite Index Testing

A composite index was created:

```sql
CREATE INDEX idx_products_status_price
ON products (status, selling_price);
```

Testing showed that MySQL could use this index when explicitly instructed with `FORCE INDEX`.

However, without `FORCE INDEX`, MySQL continued choosing the single-column price index for the combined filtering query.

The `EXPLAIN ANALYZE` test with the composite index showed:
- Actual rows: 82
- Loops: 1
- Actual time: approximately 0.0828–0.303 ms

The optimizer's estimated row count differed from the actual row count.

### 3.4 Index Selectivity

The product status distribution was examined:

```sql
SELECT status, COUNT(*) AS total_products
FROM products
GROUP BY status;
```

Result:
- ACTIVE: 500 products.

All products had the same status. Therefore, the `status` column had low selectivity in this dataset.

MySQL chose a full table scan for queries filtering only by `status`.

### 3.5 Category Index Testing

The existing foreign key index `fk_products_categories` was tested.

```sql
EXPLAIN
SELECT product_id, product_name, category_id
FROM products
WHERE category_id = 1;
```

Result:
- Access type: `ref`
- Index used: `fk_products_categories`
- Estimated rows: 34.

The index was also used during JOIN operations between `products` and `categories`.

## 4. JOIN and Aggregation Analysis

A LEFT JOIN query was tested using `EXPLAIN ANALYZE`:

```sql
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;
```

The execution plan showed:
- Nested Loop Left Join.
- Covering index scan on categories.
- Covering index lookup on products using `fk_products_categories`.
- Aggregation using a temporary table.

This demonstrated that the existing category index supported the JOIN operation.

## 5. Table Statistics

The following command was executed:

```sql
ANALYZE TABLE products;
```

Result: `OK`.

Table statistics were refreshed before repeating the execution plan analysis.

## 6. Index Maintenance Decision

After evaluating the query plans, the composite index was removed:

```sql
ALTER TABLE products
DROP INDEX idx_products_status_price;
```

Reason:
- MySQL preferred the single-column price index for the tested combined query.
- The status column had only one distinct value in the current dataset.
- Additional indexes require storage and maintenance during INSERT, UPDATE, and DELETE operations.

The single-column price index was retained because it was used by the tested price range query.

## 7. Transaction Testing

INSERT and UPDATE operations were tested using transactions.

Example:

```sql
START TRANSACTION;

UPDATE products
SET selling_price = selling_price + 1
WHERE product_id = 100;

ROLLBACK;
```

The UPDATE affected one row, and ROLLBACK successfully cancelled the change.

An INSERT test was also performed and rolled back. A subsequent SELECT confirmed that the temporary SKU did not remain in the table.

## 8. Conclusion

The performance tuning exercises demonstrated how MySQL uses indexes, evaluates query execution plans, and chooses between index scans and full table scans.

The experiments also showed that adding indexes does not always improve query performance. Index selection must consider query patterns, data distribution, selectivity, and maintenance overhead.

These activities provide practical experience in MySQL query optimization and database performance analysis.