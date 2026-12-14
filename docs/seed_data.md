# Seed Data Documentation

## Overview
This directory contains the initial master data used by the RetailOps Database Platform.

## Source File
- File: `retailops_seed.sql`
- Format: SQL dump
- Export method: MySQL `mysqldump`
- Export option: `--no-create-info --skip-triggers --no-tablespaces`

## Included Tables

| Table | Record Count |
|---|---:|
| categories | 15 |
| suppliers | 50 |
| products | 500 |
| customers | 2,000 |
| employees | 30 |
| warehouses | 10 |
| **Total** | **2,605** |

## Purpose
The seed data provides initial master records for database initialization, testing, and development.

## Notes
- The SQL file contains data only, without table creation statements.
- The database schema must be created before importing this file.
- Foreign key dependencies must be respected during database initialization.