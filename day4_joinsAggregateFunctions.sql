/*Level 3 — GROUP BY + HAVING
1️⃣1️⃣ Users who have more than 1 account
Output
user_name | total_accounts*/
SELECT u.name as user_name, COUNT(a.id) as total_accounts  FROM users u
JOIN accounts a ON u.id = a.user_id
GROUP BY u.name HAVING COUNT(a.id) > 1;

/*1️⃣2️⃣ Merchants with more than 2 transactions
Output
merchant_name | transaction_count*/
SELECT m.name as merchant_name, COUNT(t.id) as transaction_count FROM merchants m
JOIN transactions t ON m.id = t.merchant_id
GROUP BY m.name HAVING COUNT(t.id) > 2;

/*1️⃣3️⃣ Users who spent more than 3000
Output
user_name | total_spent*/
SELECT u.name user_name, SUM(t.amount) total_spent FROM users u
JOIN accounts a ON u.id = a.user_id
JOIN transactions t ON a.id = t.account_id
GROUP BY  u.name HAVING SUM(t.amount) > 3000;

/*1️⃣4️⃣ Accounts with more than 2 transactions
Output
account_id | total_transactions*/
SELECT a.id as account_id , COUNT(t.id) as total_transactions FROM accounts a
JOIN transactions t ON a.id = t.account_id
GROUP BY a.id HAVING COUNT(t.id) > 2;
