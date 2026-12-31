# DAY 10 Set 02 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## MySQL Trigger Limitations

MySQL 8.4 supports row-level BEFORE and AFTER triggers, but does not support INSTEAD OF triggers. An INSTEAD OF trigger replaces the original operation with custom logic, often on a view. MySQL provides other ways to enforce business rules.

| Trigger type | Purpose | MySQL support |
|---|---|---|
| BEFORE | Validate or modify values before the operation | Yes |
| AFTER | Record changes or maintain related information | Yes |
| INSTEAD OF | Replace the original operation | No |

I used a BEFORE UPDATE trigger with SIGNAL SQLSTATE '45000' to reject negative savings balances. A CHECK constraint could also enforce the rule on both inserts and updates, for example:

```sql
CHECK (account_type <> 'Savings' OR balance >= 0)
```

A stored procedure is a better choice when a complete business operation needs custom control. These approaches cover specific needs, rather than providing an exact replacement for INSTEAD OF triggers.

## Test observations

The invalid update returned Error Code 1644. In the five-account update, all five balances remained unchanged because InnoDB rolled back the failed statement. Earlier successful statements in a larger transaction are not automatically rolled back by this error.

The date maintenance triggers also restored the previous latest transaction date after deleting the test transaction. The tests were performed on the sample database; they do not establish production-ready concurrency handling or tamper-proof auditing.
