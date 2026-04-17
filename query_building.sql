SELECT * FROM users;
SELECT * FROM posts;
SELECT * FROM posts
WHERE user_id = 1;
SELECT * FROM users u
LEFT JOIN posts p ON u.id = p.user_id;
SELECT name FROM users;
SELECT count(*) FROM users;
SELECT u.id,u.name FROM users u
JOIN posts p ON u.id = p.user_id
GROUP BY u.id,u.name
HAVING COUNT(p.id)>1;
SELECT * FROM posts p
ORDER BY(p.id) DESC LIMIT(1);
SELECT * FROM users LIMIT(2);
SELECT u.id,u.name FROM users u
LEFT JOIN posts p ON u.id = p.user_id
GROUP BY u.id,u.name 
HAVING COUNT(p.user_id) = 0;

SELECT p.user_id,count(p.id) FROM posts p
JOIN users u ON p.user_id = u.id
GROUP BY(p.user_id)
ORDER BY(p.user_id);