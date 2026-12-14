# RetailOps DBA Platform

A Database Administration portfolio project built with **MySQL 8.4, Docker, and Python**.

RetailOps DBA Platform simulates the database infrastructure of a fictional electronics retail company. The project demonstrates practical Database Administrator responsibilities, including database design, SQL development, access control, backup and recovery, performance optimization, monitoring, and automation.

## Project Overview

RetailOps is designed to manage retail business operations, including customers, employees, products, orders, payments, warehouses, and inventory.

The project focuses on building and maintaining a reliable relational database with data integrity, security, and operational monitoring.

## Technology Stack

| Technology | Purpose |
|---|---|
| MySQL 8.4 | Relational Database Management System |
| Docker & Docker Compose | Database containerization |
| phpMyAdmin | Database administration interface |
| Python 3.14 | Database automation |
| PyMySQL | Python-MySQL connectivity |
| python-dotenv | Environment variable management |
| Git | Version control |

## Database Architecture

The database consists of 12 relational tables:

1. `customers`
2. `employees`
3. `categories`
4. `suppliers`
5. `products`
6. `orders`
7. `order_items`
8. `payments`
9. `warehouses`
10. `inventory`
11. `stock_movements`
12. `product_price_logs`

Database integrity is maintained using primary keys, foreign keys, unique constraints, check constraints, and indexes.

## Key Features

### 1. Database Design and Implementation
- Relational database architecture
- 12 database tables
- Primary key and foreign key relationships
- Data integrity constraints
- Database schema implementation

### 2. SQL Development
- JOIN, GROUP BY, and HAVING
- Common Table Expressions (CTEs)
- Subqueries and analytical queries
- Stored procedures
- Database views
- Database triggers

### 3. Database Security
- Role-Based Access Control (RBAC)
- User and role management
- Least privilege implementation
- Permission testing for finance and inventory roles

### 4. Backup and Recovery
- MySQL logical backup using `mysqldump`
- Backup of tables, records, views, procedures, and triggers
- Database restoration testing
- Recovery validation in a separate test database

**Latest recovery test:** December 14, 2026.

- 12 tables restored
- 87,106 records verified
- 5 views restored
- 3 stored procedures restored
- 4 triggers restored

### 5. Performance Optimization
- Query execution analysis using `EXPLAIN`
- Index creation and evaluation
- Query performance analysis
- Index optimization based on query patterns

### 6. Database Monitoring
- MySQL server status monitoring
- Connection and process monitoring
- Slow query log configuration
- Database health checks

### 7. Python Database Automation
- Database connection management
- Automated sales reporting
- CSV report generation
- Database health check automation

## Dataset

The project uses synthetic retail data for development and testing.

| Table | Records |
|---|---:|
| Categories | 15 |
| Suppliers | 50 |
| Products | 500 |
| Customers | 2,000 |
| Employees | 30 |
| Warehouses | 10 |
| Orders | 10,000 |
| Order Items | 30,000 |
| Payments | 9,500 |
| Inventory | 5,000 |
| Stock Movements | 30,000 |
| Product Price Logs | 1 |
| **Total** | **87,106** |

## Project Structure

```text
RetailOps-DBA-Platform/
├── database/
│   ├── schema/
│   ├── procedures/
│   ├── triggers/
│   ├── views/
│   └── seed_data/
├── backup/
├── docs/
├── reports/
├── scripts/
├── tests/
├── .gitignore
├── docker-compose.yml
├── requirements.txt
└── README.md
```

## Documentation

Detailed technical documentation is available in the `docs/` directory:

- `business_requirements.md` — Business requirements
- `database_design.md` — Database architecture and design
- `security_testing.md` — Database security and permission testing
- `backup_recovery.md` — Backup and recovery procedures
- `performance_tuning.md` — Query optimization and indexing
- `monitoring.md` — Database monitoring
- `python_automation.md` — Python automation
- `seed_data.md` — Dataset documentation

## Project Status

**Completed — Core Database Administration Portfolio Project**

Database implementation, SQL development, security testing, backup and recovery, performance optimization, monitoring, and Python automation have been implemented and tested.

## Author

**Nafisahani**  
Information Systems Student — Universitas Nasional  
Aspiring Database Administrator
