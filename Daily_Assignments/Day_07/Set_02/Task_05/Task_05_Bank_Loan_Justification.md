# DAY 07 Set 02 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## Justification for joins and subqueries

### Task 01 – Join selection

| No. | Business question | Join type | Reason |
|---:|---|---|---|
| 1 | Loans overdue by more than three instalments | INNER JOIN | I used INNER JOIN to get matching loan and customer details. |
| 2 | Customers with loans in multiple branches | INNER JOIN | I used INNER JOIN to connect customers with their loans and counted their distinct branches. |
| 3 | Guarantors who are also borrowers | SELF JOIN | I joined the customers table with itself to represent both roles and checked the guarantor and loan records. The extra self join is not necessary for the result, but I retained it for the exercise. |
| 4 | Branches with no loans | LEFT JOIN | I used LEFT JOIN to include all branches and identify those without loans using NULL. |
| 5 | Loans with customer and branch names | INNER JOIN | I used INNER JOIN to combine matching loan, customer and branch details. |
| 6 | Customers without loans | LEFT JOIN | I used LEFT JOIN to find customers who do not have matching loan records. |
| 7 | All branches with loan details | RIGHT JOIN | I used RIGHT JOIN to include every branch, even if it has no loans. |
| 8 | Loans with repayment details | INNER JOIN | I used INNER JOIN to display loans that have matching repayment records. |
| 9 | Loans without repayments | LEFT JOIN | I used LEFT JOIN to identify loans that do not have any repayment records. |
| 10 | Total loan amount per branch | LEFT JOIN | I used LEFT JOIN to include all branches and SUM() to calculate their total loan amounts. |

### Tasks 02–04 – Subquery selection

| Task | Subquery type | Reason |
|---|---|---|
| 02 – Query 1 | Correlated subquery | I used a correlated subquery to calculate the average customer loan exposure for each branch using the branch ID from the outer query. |
| 02 – Query 2 | Uncorrelated subquery | I used an independent subquery to calculate the average customer loan exposure for all branches and joined it with the customer loan details. |
| 03 – Query 1 | EXISTS | I used EXISTS to check whether a customer has at least one loan. |
| 03 – Query 2 | EXISTS and NOT EXISTS | I used EXISTS to check whether a customer has a loan and NOT EXISTS to find customers who have not made any repayments in the last 60 days. I joined repayments with loans to check payments across all loans of each customer. |
| 04 – Query 1 | Nested subquery | I used a nested subquery to find the highest loan amount in each branch, calculate the average of those amounts and compare each branch maximum with that average. I used an INNER JOIN to include branches with loans. |
