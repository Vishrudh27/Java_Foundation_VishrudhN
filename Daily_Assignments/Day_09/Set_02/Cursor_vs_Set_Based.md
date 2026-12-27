# DAY 09 Set 02 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## Cursor versus set-based comparison

I used a cursor to process active policies with overdue unpaid premiums one by one. I changed each policy to LAPSED and inserted an audit record. The NOT FOUND handler stopped the loop when there were no more policies.

I then used INSERT INTO SELECT and a bulk UPDATE to perform the same operation without a loop.

| Feature | Cursor | Set-based |
|---|---|---|
| Processing | One policy at a time | All eligible policies together |
| Loop and NOT FOUND handler | Required | Not required |
| UPDATE executions | 4 | 1 |
| INSERT executions | 4 | 1 |
| Code complexity | Higher | Lower |
| Bulk processing | Generally slower | Generally faster |

## Observed results

| Policy ID | Old status | Current status | Premium (unchanged) | Audit action |
|---|---|---|---:|---|
| 4 | ACTIVE | LAPSED | 12000 | LAPSE |
| 5 | ACTIVE | LAPSED | 18000 | LAPSE |
| 6 | ACTIVE | LAPSED | 22000 | LAPSE |
| 13 | ACTIVE | LAPSED | 8000 | LAPSE |

Both verification outputs displayed the same four records. The set-based approach requires two data modification statements instead of eight for this sample. I prefer it for this task because it is simpler and avoids row-by-row processing.

The statement counts are calculated from the code, not measured execution times. The set-based screenshot shows the final results, not the execution of the bulk statements themselves. The test assumes immediate lapse after the unpaid due date and single-session processing.
