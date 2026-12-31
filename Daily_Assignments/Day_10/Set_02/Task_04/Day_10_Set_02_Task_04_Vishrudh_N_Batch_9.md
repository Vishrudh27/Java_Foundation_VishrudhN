# DAY 10 Set 02 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## INSTEAD OF Triggers and MySQL Alternatives

An INSTEAD OF trigger replaces the original database operation with custom logic. MySQL 8.4 does not support this type of trigger.

| Trigger | Purpose | Supported in MySQL |
|---|---|---|
| BEFORE | Validates or modifies data before an operation | Yes |
| AFTER | Performs actions such as audit logging after an operation | Yes |
| INSTEAD OF | Replaces the original operation | No |

In Task 02, I used a BEFORE UPDATE trigger with SIGNAL SQLSTATE '45000' to reject negative savings account balances. A CHECK constraint can also enforce this rule.

For more complex logic, a stored procedure can control which operations are performed. These approaches are alternatives for specific use cases, not exact replacements for INSTEAD OF triggers.

