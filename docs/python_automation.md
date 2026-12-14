# Python Automation & Reporting – RetailOps DBA Platform

## 1. Overview

Python automation was implemented to support database administration activities in the RetailOps database environment.

The automation connects Python to MySQL 8.4 using PyMySQL and retrieves database information for reporting and health monitoring.

## 2. Technology Stack

- Python 3.14.5
- MySQL 8.4.13
- Docker
- PyMySQL 1.2.4
- python-dotenv
- CSV

## 3. Database Connection

Python connects to the RetailOps database using PyMySQL.

Database credentials are stored in an environment file (`.env`) to avoid hardcoding sensitive information in Python source code.

Connection configuration:
- Host: 127.0.0.1
- Port: 3307
- Database: retailops_db

## 4. Automated Sales Reporting

Script: `scripts/sales_report.py`

The script retrieves completed sales data and groups the results by product category.

Report metrics:
- Category name
- Total products sold
- Total revenue
- Total transactions

Output file:

`reports/sales_by_category.csv`

The report contains 15 product categories and is sorted by total revenue in descending order.

## 5. Database Health Check

Script: `scripts/database_health_check.py`

The health check script automatically retrieves:
- MySQL server version
- Total database tables
- Total customers
- Total products
- Total orders
- Database connection status

Verified results:
- MySQL Version: 8.4.13
- Total Tables: 12
- Total Customers: 2,000
- Total Products: 500
- Total Orders: 10,000
- Connection Status: HEALTHY

## 6. Connection Testing

Script: `scripts/test_connection.py`

The script tests the Python-to-MySQL connection by retrieving five customer records from the customers table.

The test completed successfully.

## 7. Dependency Management

Python dependencies are recorded in `requirements.txt`.

Installed libraries include:
- PyMySQL
- python-dotenv

Dependencies can be installed using:

```powershell
python -m pip install -r requirements.txt
```

## 8. Security Configuration

Database credentials are stored in `.env` and excluded from Git using `.gitignore`.

The virtual environment (`.venv/`) is also excluded from version control.

## 9. Conclusion

Python automation was successfully implemented to connect to MySQL, retrieve customer records, generate sales reports, and monitor basic database health.

These scripts demonstrate practical database administration support through automation and reporting.