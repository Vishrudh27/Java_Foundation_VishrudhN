-- DAY 08 Set 01 Task 04
-- Name: Vishrudh N
-- Batch: 9
USE bank_funds_transfer;
WITH monthly_statement AS
(
    SELECT account_id, transaction_id, transaction_date,
           transaction_type, amount, balance_after,
           LAG(balance_after) OVER
           (PARTITION BY account_id ORDER BY transaction_date, transaction_id) AS previous_balance
    FROM transactions
)
SELECT account_id,
       ROW_NUMBER() OVER
       (PARTITION BY account_id ORDER BY transaction_date, transaction_id) AS row_num,
       transaction_date, transaction_type, amount,
       COALESCE(previous_balance,
           CASE WHEN transaction_type = 'Credit' THEN balance_after - amount
                ELSE balance_after + amount END) AS previous_balance,
       balance_after
FROM monthly_statement
WHERE transaction_date >= '2026-12-01'
AND transaction_date < '2027-01-01'
ORDER BY account_id, row_num;
