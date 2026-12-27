# DAY 09 Set 01 Task 04
**Name: Vishrudh N**  
**Batch: 9**

## Cursor versus set-based comparison

I used a cursor to fetch pending orders one by one and insert a follow-up for each order older than three days. The NOT FOUND handler sets a flag when there are no more records, allowing the loop to stop.

I then used INSERT INTO SELECT to perform the same operation without a cursor or loop.

| Feature | Cursor-based | Set-based |
|---|---|---|
| Processing | One row at a time | Multiple rows in one statement |
| Loop | Required | Not required |
| NOT FOUND handler | Used to stop the loop | Not required |
| Code | Longer | Shorter |
| Performance | Generally slower for bulk inserts | Generally faster for bulk inserts |
| Suitable for | Individual row processing | Bulk operations |

Both outputs showed matching follow-ups for the visible orders 4, 5, 8 and 9, dated 2026-12-27. I prefer the set-based approach for this task because it is simpler. The complete row count was not visible in the screenshots, and execution performance was not benchmarked.
