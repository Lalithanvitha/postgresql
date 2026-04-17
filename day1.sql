CREATE DATABASE practice_db;

--Query1 to create table
CREATE TABLE users_table(
	id int PRIMARY KEY,
	name VARCHAR(225),
	email VARCHAR(225) UNIQUE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--2 Insert three values
INSERT INTO users_table(id, name, email)
VALUES
(1,'John','john@gmail.com'),
(2,'Lisa','Lisa@gmail.com'),
(3,'Ruby','Ruby@gmail.com');

/*3. Select Data
Write a query to:
get all users
get only name and email
get users created after 2024*/
SELECT * FROM users_table;
SELECT name, email FROM users_table;
SELECT name, created_at FROM users_table
WHERE created_at > '2024-01-01';

/*4. Update Data
Update the email of a user with id = 2.*/
UPDATE users_table
SET email = 'lisa1@gmail.com'
WHERE id = 2;

/*5. Delete Data
Delete a user whose id = 3.*/
DELETE FROM users_table
WHERE id = 3; 

/*6. WHERE Clause
Find users whose name starts with "A".*/
SELECT name FROM users_table
WHERE name like 'J%';

/*7. ORDER BY
Get all users sorted by created_at descending.*/
SELECT * FROM users_table
ORDER BY created_at DESC;

/*8. LIMIT
Get the latest 5 users.*/
SELECT * FROM users_table
LIMIT 1;

/*9. BETWEEN
Find users created between Jan 1 2024 and Dec 31 2024.*/
SELECT * FROM users_table
WHERE created_at BETWEEN '2026-01-01' AND '2026-03-12';

/*3️⃣ Aggregation (Very Important)
10. COUNT
Count total users
group by or over() should be used with aggregat functions .*/
SELECT * , COUNT(*) OVER() as total_users FROM users_table;

--new table creation
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INT,
    amount INT
);
INSERT INTO orders (user_id, amount) VALUES
(1, 200),
(1, 300),
(2, 150),
(2, 250),
(2, 100),
(3, 500);

SELECT * FROM orders;

/*11. GROUP BY
Assume a orders table
orders
id
user_id
amount
Find total order amount per user.*/
SELECT user_id ,SUM(amount) as amount_per_user FROM orders
GROUP BY(user_id);

/*12. HAVING
Find users whose total order amount > 5000.*/
SELECT user_id, SUM(amount) as amount_per_user FROM orders
GROUP BY(user_id) HAVING SUM(amount) > 250;

/*13. INNER JOIN
Get users with their orders.*/
SELECT * FROM users_table
JOIN orders USING(id);

/*14. LEFT JOIN
Get all users including those without orders.*/
SELECT name FROM users_table u
LEFT JOIN orders o ON u.id = o.id;

/*15. Count Orders Per User
Return:
name | order_count*/
SELECT name, count(orders.id) as order_count FROM users_table
JOIN orders USING(id)
GROUP BY name;