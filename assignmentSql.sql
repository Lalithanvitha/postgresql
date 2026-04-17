--Create customers table
CREATE TABLE customer(
cust_id INT NOT NULL PRIMARY KEY,
cust_name VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL,
address VARCHAR(225) NOT NULL
);
--Insert values into customer table
INSERT INTO customer(cust_id, cust_name, email, address)
VALUES
(1,'Raghu','raghu1@gmail.com','Chennai'),
(2,'Maithili','maithili2@gmail.com','Hyderabad'),
(3,'Pavan','pavan3@gmail.com','Visakhapatnam'),
(4,'Lakshman','lakshman4@gmail.com','Delhi'),
(5,'Urmila','urmila5@gmail.com','Hyderabad');
 --Display customer
 SELECT * FROM customer

 --Create table product
 CREATE TABLE product(
 product_id INT NOT NULL PRIMARY KEY,
 product_name VARCHAR(50) NOT NULL,
 product_price DECIMAL NOT NULL,
 quantity INT NOT NULL
);
ALTER TABLE product 
ALTER COLUMN product_price TYPE VARCHAR(20)
USING product_price :: VARCHAR;

ALTER TABLE product
ALTER COLUMN product_price TYPE float
USING product_price :: float;

ALTER TABLE product
ALTER COLUMN product_price TYPE INT
USING product_price :: INT;


--Insert values into product table
INSERT INTO product(product_id,product_name,product_price,quantity)
VALUES
(1,'Iphone',50000,4),
(2,'Macbook',100000,2),
(3,'Samsung Galaxy',70000,1),
(4,'Google phone',80000,3),
(5,'Oneplus bluetooth',12000,5);
--Display product table
SELECT * FROM product;
UPDATE product
SET quantity = 3 WHERE product_id = 3;

--Create orders table 
CREATE TABLE orders(
order_id INT NOT NULL PRIMARY KEY,
cust_id INT NOT NULL,
product_id INT NOT NULL,
amount DECIMAL NOT NULL,
order_date DATE NOT NULL,
CONSTRAINT fk FOREIGN KEY(cust_id) REFERENCES customer(cust_id),
CONSTRAINT fk_name FOREIGN KEY(product_id) REFERENCES product(product_id)
);
--Insert values into order table
INSERT INTO orders(order_id,cust_id,product_id,amount,order_date)
VALUES
(1,2,4,0,'2024-03-15'),
(2,4,3,0,'2025-05-24'),
(3,3,1,0,'2023-09-26'),
(5,2,3,0,'2023-12-23'),
(6,1,2,0,'2026-02-13');
--Display order table
SELECT * FROM orders;

/*1 Basic SELECT
Write a query to display all customers from Hyderabad.*/
SELECT cust_name AS Customers_from_Hyderabad, address AS city FROM customer
WHERE address = 'Hyderabad';

/*2 Filtering
Find all products with price greater than 10000.*/
SELECT product_name AS products_with_price_greater_than_10000 ,product_price FROM product
WHERE product_price > 10000;

/*3 JOIN
Display the following information:
Customer Name
Product Name
Quantity
Order Date*/
SELECT c.cust_name AS Customer_Name, p.product_name AS Product_Name,
p.quantity AS Quantity, o.order_date AS Order_Date
FROM customer c
JOIN orders o ON c.cust_id = o.cust_id
JOIN product p ON o.product_id = p.product_id;

/*4 Aggregate Functions
Find the total number of orders placed by each customer.*/
SELECT c.cust_name AS customer, COUNT(o.order_id) AS Total_no_of_orders
FROM customer c
JOIN orders o USING(cust_id)
GROUP BY c.cust_name;

/*5 GROUP BY
Find the total quantity of products sold for each product.*/
SELECT p.product_name , COUNT(quantity) AS total_quantity_sold FROM product p
JOIN orders o ON p.product_id = o.product_id
GROUP BY product_name;

/*6 HAVING
Find products where the total quantity sold is greater than 2.*/
SELECT p.product_name AS product, COUNT(quantity) AS total_quantity FROM product p
JOIN orders o USING(product_id)
GROUP BY product_name HAVING COUNT(quantity)>2;

/*7 ORDER BY
List products ordered by price in descending order.*/
SELECT product_name AS Product, product_price AS Product_Price_Desc FROM product
ORDER BY product_price DESC;

/*8 Subquery
Find customers who have placed more than one order.*/
SELECT c.cust_name AS customer , COUNT(o.order_id) AS no_of_orders FROM customer c
JOIN orders o USING(cust_id)
GROUP BY cust_name HAVING COUNT(o.order_id)>1;

/*9 INSERT
Insert a new customer.
Example:
Name: XYZ
City: Pune
Signup Date: 2024-02-01*/
INSERT INTO customer(cust_id, cust_name, email, address )
VALUES(6,'Dasaradh','dasaradh6@gmail.com','Delhi');
SELECT * FROM customer;


/*10 UPDATE
Update the price of a product by increasing it by 10%.*/
UPDATE product
SET product_price = product_price + product_price*10/100
WHERE product_id = 2;
SELECT * FROM product;


/*11 DELETE
Delete all orders placed before 2024-01-01.*/
DELETE FROM orders 
WHERE order_date < '2024-01-01';
SELECT * FROM orders;

--Inserting deleted values into orders
INSERT INTO orders(order_id,cust_id,product_id,amount,order_date)
VALUES
(3,3,1,0,'2023-09-26'),
(5,2,3,0,'2023-12-23');



