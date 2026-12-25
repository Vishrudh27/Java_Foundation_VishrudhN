# DAY 08 Set 03 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## ACID properties

| Property | Retail inventory example |
|---|---|
| Atomicity | If payment fails, the stock deduction, order and order line are rolled back together. |
| Consistency | I check the available stock before reserving it so that stock does not become negative. |
| Isolation | SELECT FOR UPDATE locks the product row so competing reservations must wait. |
| Durability | A committed order remains saved after a database restart under normal durable settings. |

## Non-transactional table

I used a separate MyISAM table with 50 units of stock and deducted 10 units.

```sql
USE retail_inventory_reservation;
CREATE TABLE stock_test (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    stock INT
) ENGINE = MyISAM;
INSERT INTO stock_test VALUES (1, 'Mouse', 50);
START TRANSACTION;
UPDATE stock_test SET stock = stock - 10 WHERE product_id = 1;
ROLLBACK;
SELECT * FROM stock_test;
```

The result grid showed 40 units, which matches the expected MyISAM behaviour. The rollback statement is outside the visible screenshot. MyISAM cannot undo the stock deduction through rollback, so it cannot guarantee atomicity for this reservation process.
