# DAY 05 Set 02 Task 02

Name: Vishrudh N  
Batch: 9

## Data types chosen

| Data type | Used for | Reason |
|---|---|---|
| INT | IDs | Stores numeric keys and supports AUTO_INCREMENT. |
| VARCHAR | Names, address, account number and type | Stores variable-length text. Account numbers may contain leading zeros or letters. |
| DECIMAL(15,2) | Balance | Stores money exactly with two decimal places, avoiding floating-point rounding errors. |
| DATE | Opened date | Stores the account opening date for date-based filtering. |

I used UNIQUE for account numbers and named CHECK constraints to prevent negative balances and restrict account types to Savings and Current. I assumed that overdrafts are not allowed.
