/*1️⃣ Show all users with their accounts
Output
user_name | account_type | balance*/
SELECT name as user_name, account_type, balance FROM users u
JOIN accounts a ON u.id = a.user_id;

/*https://chatgpt.com/share/69b3f05b-9b64-800b-981c-1ac9ba0d88c0*/
/*2️⃣ Show all transactions with user name
Output
user_name | transaction_id | amount*/
SELECT name as user_name, t.id as transaction_id, amount FROM users u 
JOIN accounts a ON a.user_id = u.id
JOIN transactions t ON a.id = t.account_id;

/*3️⃣ Show transactions with merchant name
Output
merchant_name | amount | status*/
SELECT m.name AS mercants_name, t.amount, t.status FROM merchants m
JOIN transactions t ON m.id = t.merchant_id;

/*4️⃣ Show user name, account type, and transaction amount
Output
user_name | account_type | amount*/
SELECT u.name user_name, a.account_type, t.amount FROM users u
JOIN accounts a ON u.id = a.user_id
JOIN transactions t ON a.id = t.account_id;

/*5️⃣ Show all merchants used by each user
Output
user_name | merchant_name*/
SELECT u.name user_name, m.name merchant_name FROM users u
JOIN accounts a ON u.id = a.user_id
JOIN transactions t ON a.id = t.account_id
JOIN merchants m ON t.merchant_id = m.id;

/*Level 2 — JOIN + Aggregate Functions
6️⃣ Total transactions per user
Output
user_name | total_transactions*/
SELECT u.name user_name, COUNT(t.id) total_transactions FROM users u
JOIN accounts a ON u.id = a.user_id
JOIN transactions t ON a.id = t.account_id
GROUP BY(u.name);

/*7️⃣ Total amount spent by each user
Output
user_name | total_spent*/
SELECT u.name user_name, SUM(t.amount) total_spent FROM users u
JOIN accounts a ON u.id = a.user_id
JOIN transactions t ON a.id = t.account_id
GROUP BY(u.name);

/*8️⃣ Number of accounts per user
Output
user_name | total_accounts*/
SELECT u.name as user_name, COUNT(a.account_type) total_acounts FROM users u
JOIN accounts a ON u.id = a.user_id
GROUP BY(u.name);

/*9️⃣ Total balance per user
Output
user_name | total_balance*/
SELECT u.name user_name, SUM(a.balance) total_balance FROM users u
JOIN accounts a ON u.id = a.user_id
GROUP BY (u.name);

/*🔟 Total transactions per merchant
Output
merchant_name | total_transactions*/
SELECT m.name merchant_name, COUNT(t.id) total_transactions FROM merchants m
JOIN transactions t ON m.id = t.merchant_id
GROUP BY (m.name);



