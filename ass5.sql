-- Assignment 5 : SQL Grouping and database views

-- Customer table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    dob DATE,
    city VARCHAR(50),
    account_type VARCHAR(50)
);

-- branch table
CREATE TABLE Branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    city VARCHAR(50)
);

-- Account table
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    balance DECIMAL(10,2),
    account_type VARCHAR(50),
    branch_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- Transactions table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2),
    transaction_type VARCHAR(20),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- loan table
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    loan_type VARCHAR(20),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 1. Retrieve the total balance for each account type.
SELECT account_type, SUM(balance) AS TotalBalance
FROM Accounts
GROUP BY account_type;

-- 2. Count the number of accounts in each branch.
SELECT branch_id, COUNT(*) AS TotalAccounts
FROM Accounts
GROUP BY branch_id;

-- 3. Find the number of customers in each city.
SELECT city, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY city;

-- 4. Show the number of loans approved per loan type.
SELECT loan_type, COUNT(*) AS ApprovedLoans
FROM Loans
WHERE status = 'Approved'
GROUP BY loan_type;

-- 5. Find the total number of transactions for each transaction type.
SELECT transaction_type, COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY transaction_type;

-- 6. Show the customers who do not have a loan.
SELECT *
FROM Customers c
LEFT JOIN Loans l ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

-- 7. Retrieve customers who have accounts in more than one branch.
SELECT customer_id
FROM Accounts
GROUP BY customer_id
HAVING COUNT(DISTINCT branch_id) > 1;

-- 8. Find all accounts that have not had any deposits in the last 3 months.
SELECT a.*
FROM Accounts a
WHERE a.account_id NOT IN (
    SELECT account_id
    FROM Transactions
    WHERE transaction_type = 'Deposit'
      AND transaction_date >= CURDATE() - INTERVAL 3 MONTH
);

-- 9. Display the account types where the total balance is below ₹25,000.
SELECT account_type, SUM(balance) AS TotalBalance
FROM Accounts
GROUP BY account_type
HAVING SUM(balance) < 25000;

-- 10. Find the total balance per account type where the balance is above ₹50,000.
SELECT account_type, SUM(balance) AS TotalBalance
FROM Accounts
WHERE balance > 50000
GROUP BY account_type;

-- 11. Retrieve the count of transactions made on dates where more than 5 transactions occurred.
SELECT transaction_date, COUNT(*) AS TransactionCount
FROM Transactions
GROUP BY transaction_date
HAVING COUNT(*) > 5;

-- 12. Find the top 3 transaction days with the highest total transaction amount.
SELECT transaction_date, SUM(amount) AS TotalAmount
FROM Transactions
GROUP BY transaction_date
ORDER BY TotalAmount DESC
LIMIT 3;

-- 13. Find customers who have a loan but no account in the bank.
SELECT c.*
FROM Customers c
JOIN Loans l ON c.customer_id = l.customer_id
LEFT JOIN Accounts a ON c.customer_id = a.customer_id
WHERE a.account_id IS NULL;

