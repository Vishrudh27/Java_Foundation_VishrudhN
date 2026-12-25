# DAY 08 Set 01 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## Autocommit and isolation levels

I used account 101 to understand how transactions work. With autocommit disabled, I can undo changes using ROLLBACK before committing. With autocommit enabled, standalone updates are committed automatically.

| Isolation level | First read | Second read | After commit |
|---|---:|---:|---:|
| READ COMMITTED | 7000 | 8000 | 8000 |
| REPEATABLE READ | 7000 | 7000 | 8000 |

READ COMMITTED reads the latest committed data, while REPEATABLE READ keeps the same snapshot for ordinary reads within a transaction.

I verified autocommit-enabled behaviour. The table shows the expected isolation-level results, which were not fully verified in my experiment.
