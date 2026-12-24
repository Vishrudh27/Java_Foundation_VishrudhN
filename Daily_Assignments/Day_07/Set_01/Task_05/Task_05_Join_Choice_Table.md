# DAY 07 Set 01 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## Join Type and Reason for Selection

| S.No. | Business question | Join type | Reason for using the join |
|---|---|---|---|
| 1 | Shipments delayed by more than two days with carrier names | INNER JOIN | I used INNER JOIN to get shipments that have matching carrier and delivery records. |
| 2 | Hubs with no outbound shipments | LEFT JOIN | I used LEFT JOIN to include all hubs and find those without outbound shipments using NULL. |
| 3 | Employees with their supervisors | SELF JOIN (LEFT JOIN) | I used a self join because both employees and supervisors are stored in the same table. LEFT JOIN also includes employees without supervisors. |
| 4 | Shipments with customer names and shipping costs | INNER JOIN | I used INNER JOIN to get shipment details along with their matching customer details. |
| 5 | Shipments with origin and destination hub names | INNER JOIN | I joined the hubs table twice to get both the origin and destination hub names. |
| 6 | Customers without shipments | LEFT JOIN | I used LEFT JOIN to include all customers and identify those who have not placed any shipments. |
| 7 | All carriers with their shipments | RIGHT JOIN | I used RIGHT JOIN to display all carriers, even if they do not have any shipments. |
| 8 | All hubs with their incoming shipments | RIGHT JOIN | I used RIGHT JOIN to include all destination hubs, even if they have no incoming shipments. |
| 9 | Shipments with delivery dates and status | INNER JOIN | I used INNER JOIN to display shipments that have matching delivery event records. |
| 10 | Employees working under the same supervisor | SELF JOIN (INNER JOIN) | I joined the employees table with itself to find employees who report to the same supervisor. |
