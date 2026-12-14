# Database Security Testing

## 1. Overview

This document describes the database security testing performed on the RetailOps Database Platform using MySQL 8.4.

The purpose of this testing is to verify that Role-Based Access Control (RBAC) works correctly and that each database user can only perform operations according to their assigned role.

## 2. Database Users and Roles

The project implements two database roles:

| Database User | Assigned Role | Responsibility |
|---|---|---|
| retailops_finance | role_finance | Access financial and payment information |
| retailops_inventory | role_inventory | Access inventory information and manage stock movements |

Both users are assigned their respective roles as default roles.

## 3. Security Testing Results

| No. | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| 1 | Finance reads vw_payment_summary | Query allowed | Query successful | PASS |
| 2 | Finance updates payments | Access denied | UPDATE command denied | PASS |
| 3 | Inventory reads vw_product_inventory | Query allowed | Query successful | PASS |
| 4 | Inventory deletes stock_movements | Access denied | DELETE command denied | PASS |
| 5 | Inventory updates inventory | Update allowed | Query successful; 1 row matched, 0 changed | PASS |
| 6 | Inventory inserts stock_movements | Insert allowed | 1 row inserted successfully | PASS |
| 7 | Cleanup of test data | Test record removed | 1 row deleted successfully | PASS |

## 4. Access Control Validation

The testing confirmed that:

- Finance users can read the authorized payment view.
- Finance users cannot directly update payment records.
- Inventory users can read the authorized inventory view.
- Inventory users cannot delete stock movement records.
- Inventory users can update inventory records.
- Inventory users can insert new stock movement records.

## 5. Test Data Cleanup

The test record inserted into the stock_movements table was successfully deleted after the INSERT permission test.

This cleanup ensured that temporary testing data did not remain in the operational dataset.

## 6. Conclusion

The database security testing was successfully completed.

The implemented Role-Based Access Control (RBAC) mechanism works according to the assigned permissions for Finance and Inventory users.

The results demonstrate the implementation of the Least Privilege principle, where each user receives permissions based on operational responsibilities.

**Database Environment:** MySQL 8.4  
**Project:** RetailOps-DBA-Platform  
**Testing Status:** PASSED