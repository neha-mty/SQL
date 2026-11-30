DROP TABLE orders;
CREATE TABLE users (
  user_id INT PRIMARY KEY,
  name    VARCHAR(50) NULL
) ENGINE=InnoDB;

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product    VARCHAR(50) NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
  order_id   INT PRIMARY KEY,
  user_id    INT NOT NULL,
  product_id INT NULL,
  amount     DECIMAL(10,2) NULL,
  CONSTRAINT fk_orders_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id),
  CONSTRAINT fk_orders_product
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
) ENGINE=InnoDB;


CREATE INDEX idx_orders_user_id  ON `orders`(user_id);

CREATE INDEX idx_orders_product_id ON`orders`(product_id);

CREATE INDEX idx_orders_user_product ON `orders`(user_id,product_id);
CREATE INDEX idx_orders_user_amount ON `orders`(user_id,amount);

INSERT INTO users (user_id, name) VALUES
(1, 'Ayaan'),
(2, 'Sneha'),
(3, 'Rohit'),
(4, 'Kavya'),
(5, 'Zoya'),
(6, 'Arjun'),
(7, ''),
(8, NULL);

INSERT INTO products (product_id, product) VALUES
(10, 'Tablet'),
(11, 'Headphones'),
(12, 'Keyboard');

INSERT INTO orders (order_id, user_id, product_id, amount) VALUES
(101, 1, 10, 1200.00),
(102, 1, 11,  300.00),
(103, 1, 12,  150.00),
(104, 3, 10, 1100.00),
(105, 3, 11,  350.00),
(106, 4, 11,  400.00),
(107, 1, 11,  250.00),
(108, 1, 12,  NULL),
(109, 3, 11,  349.00),
(110, 3, 11,   50.00),
(111, 4, NULL,  50.00),
(112, 4, 11,   10.00);




--print the order id and user id from user table
--row subquery
SELECT 
o.order_id,
(select u.name FROM users u WHERE u.user_id=o.user_id)
 as name
FROM orders o;

SELECT
  o.order_id,
  (SELECT u.name FROM users u WHERE u.user_id = o.user_id) as name 
From orders o

--AUDIT orders above avg
--scalar subquery
SELECT
o.order_id,
o.product_id,
o.amount
FROM orders AS o
WHERE o.amount>(SELECT avg(o2.amount) FROM orders o2);



--usres who have any order
--col subquery
SELECT 
u.user_id,u.name
FROM users as u
where u.user_id IN(select distinct(o.user_id )from orders o)


--table subquery

select max(t.total_spend) FROM (SELECT
o.user_id,SUM(o.amount) as total_spend
FROM orders as o
GROUP BY o.user_id)as t;


SELECT
u.user_id
from users u
where u.user_id IN(SELECT DISTINCT(o.user_id) FROM orders o);



SELECT
 o.user_id,
 o.product_id
FROM orders o
WHERE o.product_id IN (SELECT p.product_id
FROM products AS p WHERE p.product='Tablet'
)


SELECT p.product_id
FROM products AS p WHERE p.product='Tablet'

--1=true
--0=false

SELECT 1 FROM products p WHERE p.product ='Tablet'


SELECT u.user_id,u.name from users u 
WHERE EXISTS(
    SELect 1 FROM orders o WHERE o.user_id =u.user_id
)

SELECT u.user_id,u.name from users u 
WHERE EXISTS(
    SELect 1 FROM orders o WHERE o.user_id =u.user_id
AND amount>=500)


--not exists\\\


SELECT u.user_id,u.name from users u 
WHERE NOT EXISTS(
    SELect 1 FROM orders o WHERE o.user_id =u.user_id
)
--Find users who bought all products
SELECT u.user_id,u.name from users u 
WHERE NOT EXISTS(
    SELect 1 FROM products p   WHERE NOT EXISTS(SELECT 1 FROM orders o WHERE o.user_id=u.user_id AND o.product_id=p.product_id
))
--ind the highest order amount placed by each user.

SELECT
  u.user_id,
  u.name,
  (
    SELECT MAX(o.amount)
    FROM orders o
    WHERE o.user_id = u.user_id
  ) AS max_amount
FROM users u
WHERE EXISTS (
  SELECT 1
  FROM orders o
  WHERE o.user_id = u.user_id
)
ORDER BY max_amount DESC;



--find which order produced the maximum amount
SELECT
  o.user_id,
  o.product_id,
  o.amount
FROM orders o
WHERE o.amount = (
  SELECT MAX(o2.amount)
  FROM orders o2
  WHERE o2.user_id = o.user_id
);