# DAY 10 Set 03 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## CHECK Constraint vs Trigger vs Stored Procedure

| Method | When it is useful | Hospital example |
|---|---|---|
| CHECK constraint | A simple condition involving values in the same row | Ensure occupied beds are between zero and the ward capacity. |
| Trigger | A rule that must run automatically during an INSERT, UPDATE or DELETE | Prevent an admission when the destination ward is full and maintain the occupancy count. |
| Stored procedure | A business operation involving multiple steps or tables | Reserve a bed, insert the admission and complete related records in one transaction. |

I used the following CHECK constraint to prevent an invalid occupancy value:

```sql
CHECK (occupied_beds >= 0 AND occupied_beds <= capacity)
```

The CHECK constraint alone cannot compare the number of rows in the admissions table with the capacity of a ward. That is why I used a trigger to reserve a bed before inserting an admission.

A stored procedure can be a better choice for a complete admission workflow involving several steps, error handling and transaction control. It should use an atomic reservation and must be the controlled entry point if it replaces the trigger. Otherwise, a direct INSERT could bypass its checks.

For this exercise, the CHECK constraint and trigger work together. The trigger automatically enforces the admission rule, and the CHECK constraint protects the occupancy value.
