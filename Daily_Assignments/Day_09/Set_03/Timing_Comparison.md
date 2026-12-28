# DAY 09 Set 03 Task 04

**Name: Vishrudh N**  
**Batch: 9**

## Telecom Low-Balance Follow-up – Timing comparison

I used a cursor to insert notifications one by one for prepaid subscribers with a balance below 50. I then used a single INSERT SELECT to perform the same operation.

| Comparison | Cursor | Set-based |
| --- | --- | --- |
| Processing | Row by row | Single INSERT SELECT |
| Observed time | 31.196 ms | 59.403 ms |
| Rows displayed | 7 | 7 |

The results showed subscriber IDs 2, 3, 4, 6, 11, 13 and 18. The cursor took 28.207 ms less time in this run.

## Corrected reset

I included subscriber 18 in the reset so both methods can be tested with the same seven subscribers. The reset is commented out in the SQL file to avoid deleting existing evidence accidentally.

## Timing limitation

The original reset missed subscriber 18, so the set-based method may have inserted only six new rows. Both screenshots show seven stored rows, not necessarily seven new inserts. I have not retested the corrected reset.

The timings are from a single run and include client and transaction overhead. I would prefer the set-based method for larger data because it avoids looping, but this test alone does not prove that either method is faster in general.
