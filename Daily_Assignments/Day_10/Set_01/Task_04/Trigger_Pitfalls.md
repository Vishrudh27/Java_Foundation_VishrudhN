# DAY 10 Set 01 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## Trigger risks

- **Hidden logic:** Triggers run automatically. If a developer does not know that a trigger exists, an update may produce unexpected changes or errors.
- **Cascading effects:** A trigger may modify another table and activate its triggers. This can increase execution time and make errors difficult to trace.

## When application code is better

I would use application code for notifying customers about a price change through email or SMS. This requires external services, error handling and retry logic, which are easier to manage in the application.

## Audit limitation

The audit trigger records price changes, but it does not make the audit table tamper-evident by itself. Direct modifications should be restricted, and stronger integrity controls are needed to detect tampering.
