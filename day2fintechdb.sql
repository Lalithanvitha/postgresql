CREATE DATABASE fintech_db;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM users;

INSERT INTO users (name,email) VALUES
('Anu','anu@gmail.com'),
('Ravi','ravi@gmail.com'),
('John','john@gmail.com'),
('Meera','meera@gmail.com');

CREATE TABLE accounts (
    id SERIAL PRIMARY KEY,
    user_id INT,
    account_type VARCHAR(20),  -- savings / current / wallet
    balance DECIMAL(12,2),

    FOREIGN KEY (user_id)
    REFERENCES users(id)
);

SELECT * FROM accounts;

INSERT INTO accounts (user_id,account_type,balance) VALUES
(1,'savings',50000),
(1,'wallet',5000),
(2,'savings',30000),
(3,'current',20000),
(4,'wallet',10000);

CREATE TABLE merchants (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50)
);
SELECT * FROM merchants;
INSERT INTO merchants (name,category) VALUES
('Amazon','shopping'),
('Swiggy','food'),
('Flipkart','shopping'),
('Uber','travel'),
('Reliance Digital','electronics');

CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    account_id INT,
    merchant_id INT,
    amount DECIMAL(10,2),
    type VARCHAR(10),       -- debit / credit
    status VARCHAR(10),     -- success / failed
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (account_id)
    REFERENCES accounts(id),

    FOREIGN KEY (merchant_id)
    REFERENCES merchants(id)
);

SELECT * FROM transactions;

INSERT INTO transactions (account_id,merchant_id,amount,type,status) VALUES
(1,1,2000,'debit','success'),
(1,2,500,'debit','success'),
(2,3,1500,'debit','success'),
(3,4,700,'debit','failed'),
(4,2,300,'debit','success'),
(5,1,2500,'debit','success'),
(1,5,4000,'debit','success'),
(2,4,800,'debit','success'),
(3,1,1200,'debit','success'),
(4,3,900,'debit','success');

/*Level 1 — Basic Join + Aggregate
1️⃣ Total Transactions Per User
Output
user_name | total_transactions*/






