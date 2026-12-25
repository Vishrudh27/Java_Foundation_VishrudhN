# DAY 08 Set 02 Task 02

**Name: Vishrudh N**  
**Batch: 9**

## Locking observation

I used `SELECT ... FOR UPDATE` to lock a seat during booking. In two independent sessions, the second transaction should wait until the first releases the lock. If the first booking is committed, the second should find the seat unavailable.

In my test, passenger 7 booked seat 6 successfully. When I tried to book the same seat again, MySQL returned error 1062 because the seat ID must be unique. This confirmed that duplicate bookings were prevented. The simultaneous lock wait was not verified.
