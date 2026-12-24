-- DAY 07 Set 02 Task 05
-- Name: Vishrudh N
-- Batch: 9
-- Bank Loan Portfolio - Tasks 01 to 04
USE bank_loan;

-- TASK 01
-- 1. Loans overdue by more than three instalments
SELECT l.loan_id, c.first_name, c.last_name,
l.loan_amount, l.overdue_instalments
FROM loans l INNER JOIN customers c ON l.customer_id = c.customer_id
WHERE l.overdue_instalments > 3;

-- 2. Customers with loans in multiple branches
SELECT c.customer_id, c.first_name, c.last_name,
COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

-- 3. Guarantors who are also borrowers (self join retained for exercise)
SELECT DISTINCT c1.customer_id, c1.first_name, c1.last_name
FROM customers c1 INNER JOIN guarantors g ON c1.customer_id = g.customer_id
INNER JOIN customers c2 ON c1.customer_id = c2.customer_id
INNER JOIN loans l ON c2.customer_id = l.customer_id;

-- 4. Branches with no loans
SELECT b.branch_id, b.branch_name FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id WHERE l.loan_id IS NULL;

-- 5. Loans with customer and branch names
SELECT l.loan_id, c.first_name, c.last_name, b.branch_name, l.loan_amount
FROM loans l INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id;

-- 6. Customers without loans
SELECT c.customer_id, c.first_name, c.last_name FROM customers c
LEFT JOIN loans l ON c.customer_id = l.customer_id WHERE l.loan_id IS NULL;

-- 7. All branches with loan details
SELECT b.branch_name, l.loan_id, l.loan_amount FROM loans l
RIGHT JOIN branches b ON l.branch_id = b.branch_id;

-- 8. Loans with repayment details
SELECT l.loan_id, l.loan_amount, r.repayment_date, r.amount FROM loans l
INNER JOIN repayments r ON l.loan_id = r.loan_id;

-- 9. Loans without repayments
SELECT l.loan_id, l.loan_amount FROM loans l
LEFT JOIN repayments r ON l.loan_id = r.loan_id WHERE r.repayment_id IS NULL;

-- 10. Total loan amount per branch
SELECT b.branch_name, COALESCE(SUM(l.loan_amount), 0) AS total_loan_amount
FROM branches b LEFT JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name;

-- TASK 02
-- 1. Correlated subquery: exposure above branch average per borrower
SELECT c.customer_id, c.first_name, c.last_name,
b.branch_name, SUM(l.loan_amount) AS total_exposure
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
JOIN branches b ON l.branch_id = b.branch_id
GROUP BY c.customer_id, c.first_name, c.last_name, b.branch_id, b.branch_name
HAVING SUM(l.loan_amount) >
(
    SELECT SUM(l2.loan_amount) / COUNT(DISTINCT l2.customer_id)
    FROM loans l2 WHERE l2.branch_id = b.branch_id
);

-- 2. Uncorrelated subquery
SELECT c.customer_id, c.first_name, c.last_name,
b.branch_name, SUM(l.loan_amount) AS total_exposure
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
JOIN branches b ON l.branch_id = b.branch_id
JOIN
(
    SELECT branch_id, SUM(loan_amount) / COUNT(DISTINCT customer_id) AS branch_avg
    FROM loans GROUP BY branch_id
) a ON b.branch_id = a.branch_id
GROUP BY c.customer_id, c.first_name, c.last_name, b.branch_id, b.branch_name, a.branch_avg
HAVING SUM(l.loan_amount) > a.branch_avg;

-- TASK 03
-- 1. Customers with loans
SELECT c.customer_id, c.first_name, c.last_name FROM customers c
WHERE EXISTS
(
    SELECT l.loan_id FROM loans l WHERE l.customer_id = c.customer_id
);

-- 2. Customers with loans but no repayments in the last 60 days
SELECT c.customer_id, c.first_name, c.last_name FROM customers c
WHERE EXISTS
(
    SELECT l.loan_id FROM loans l WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS
(
    SELECT r.repayment_id FROM repayments r
    JOIN loans l ON r.loan_id = l.loan_id
    WHERE l.customer_id = c.customer_id
    AND r.repayment_date BETWEEN DATE_SUB(CURDATE(), INTERVAL 60 DAY) AND CURDATE()
);

-- TASK 04
-- 1. Branches whose highest loan exceeds the average of branch maximums
SELECT b.branch_name, MAX(l.loan_amount) AS highest_loan
FROM branches b JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) >
(
    SELECT AVG(max_loan)
    FROM
    (
        SELECT MAX(loan_amount) AS max_loan FROM loans GROUP BY branch_id
    ) a
);
