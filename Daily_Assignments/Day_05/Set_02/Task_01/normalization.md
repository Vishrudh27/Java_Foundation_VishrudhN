# DAY 05 Set 02 Task 01

**Name:** Vishrudh N  
**Batch:** 9

# Bank Branch Accounts

## Original spreadsheet

The bank maintains customer and account details in a single spreadsheet.

| Customer | Address | Account Number | Account Type | Branch | Relationship Manager | Balance |
| --- | --- | --- | --- | --- | --- | ---: |
| Arun | Coimbatore | ACC101 | Savings | Gandhipuram | Ravi | 25000 |
| Arun | Coimbatore | ACC102 | Current | Gandhipuram | Ravi | 50000 |
| Priya | Chennai | ACC103 | Savings | T Nagar | Kumar | 35000 |

I noticed that customer and manager details are repeated across accounts.

## Anomalies in the original spreadsheet

- **Insertion anomaly:** A new customer cannot be recorded independently without an account or empty account fields.
- **Update anomaly:** Changing Arun's address requires updating both account records.
- **Deletion anomaly:** Deleting Priya's only account also removes her customer details.

## Functional dependencies

I assume customer and manager names uniquely identify them in the sample data, each account has one customer and one manager, and each manager works in one branch.

```text
account_number -> customer, account_type, relationship_manager, balance
customer -> address
relationship_manager -> branch
```

## First Normal Form (1NF)

Each column contains a single value, and the account number uniquely identifies each row. So the original spreadsheet satisfies 1NF.

## Second Normal Form (2NF)

The primary key is `account_number`, which is a single column. There are no partial dependencies, so the spreadsheet satisfies 2NF.

## Third Normal Form (3NF)

Customer address depends on the customer, and branch depends on the relationship manager rather than directly on the account number.

```text
account_number -> customer -> address
account_number -> relationship_manager -> branch
```

I separated customers and relationship managers into their own tables to remove these transitive dependencies. I also created a branches table to manage branch details separately.

## Final normalized schema

| Table | Columns | Primary Key | Foreign Keys |
| --- | --- | --- | --- |
| customers | customer_id, customer_name, address | customer_id | - |
| branches | branch_id, branch_name | branch_id | - |
| relationship_managers | manager_id, manager_name, branch_id | manager_id | branch_id |
| accounts | account_id, account_number, customer_id, manager_id, account_type, balance, opened_date | account_id | customer_id, manager_id |

I added `opened_date` for date filtering in Task 04. The account number is UNIQUE and NOT NULL.

## Boyce-Codd Normal Form (BCNF)

Under the assumed dependencies, every non-trivial functional dependency in the final tables has a superkey as its determinant. Hence, the tables satisfy BCNF.

## Candidate and composite keys

| Table | Candidate Keys |
| --- | --- |
| customers | customer_id |
| branches | branch_id |
| relationship_managers | manager_id |
| accounts | account_id, account_number (independent keys) |

The final schema uses single-column primary keys. A composite key such as `(customer_id, account_id)` could be used in a joint-account mapping table, but it is not required in this design.

## ER diagram relationships

| Parent Table | Child Table | Relationship |
| --- | --- | --- |
| branches | relationship_managers | One-to-many |
| relationship_managers | accounts | One-to-many |
| customers | accounts | One-to-many |
