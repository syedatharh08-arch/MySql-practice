
DROP DATABASE IF EXISTS joins_demo;
CREATE DATABASE joins_demo;
USE joins_demo;

-- ------------------------------------------------------------
-- HUB 1: stores (connects all standalone demo tables)
-- ------------------------------------------------------------
CREATE TABLE stores (
    id   INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
INSERT INTO stores VALUES (1, 'Main Store');

-- ------------------------------------------------------------
-- HUB 2: refs (connects bank & ledger)
-- ------------------------------------------------------------
CREATE TABLE refs (
    ref      VARCHAR(20) PRIMARY KEY,
    store_id INT,
    CONSTRAINT fk_refs_store FOREIGN KEY (store_id) REFERENCES stores(id)
);
INSERT INTO refs VALUES ('A',1),('B',1),('C',1),('D',1);

-- ------------------------------------------------------------
-- customers / products / orders / order_items
-- ------------------------------------------------------------
CREATE TABLE customers (
    id       INT PRIMARY KEY,
    name     VARCHAR(100) NOT NULL,
    email    VARCHAR(150),
    city     VARCHAR(100),
    store_id INT,
    CONSTRAINT fk_customers_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE products (
    id       INT PRIMARY KEY,
    title    VARCHAR(100),
    store_id INT,
    CONSTRAINT fk_products_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE orders (
    id          INT PRIMARY KEY,
    customer_id INT,
    amount      DECIMAL(10,2),
    status      VARCHAR(20),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    order_id   INT,
    product_id INT,
    qty        INT,
    CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders(id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(id)
);

-- ------------------------------------------------------------
-- invoices / payments
-- ------------------------------------------------------------
CREATE TABLE invoices (
    id       INT PRIMARY KEY,
    order_id INT,
    amount   DECIMAL(10,2),
    CONSTRAINT fk_invoices_order FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE payments (
    id         INT PRIMARY KEY,
    invoice_id INT,
    amount     DECIMAL(10,2),
    CONSTRAINT fk_payments_invoice FOREIGN KEY (invoice_id) REFERENCES invoices(id)
);

-- ------------------------------------------------------------
-- courses / students / enrollments
-- ------------------------------------------------------------
CREATE TABLE courses (
    id       INT PRIMARY KEY,
    title    VARCHAR(100),
    store_id INT,
    CONSTRAINT fk_courses_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE students (
    id       INT PRIMARY KEY,
    name     VARCHAR(100) NOT NULL,
    store_id INT,
    CONSTRAINT fk_students_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE enrollments (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id  INT,
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id) REFERENCES students(id),
    CONSTRAINT fk_enrollments_course  FOREIGN KEY (course_id)  REFERENCES courses(id)
);

-- ------------------------------------------------------------
-- employees (SELF JOIN FK)
-- ------------------------------------------------------------
CREATE TABLE employees (
    id         INT PRIMARY KEY,
    name       VARCHAR(100),
    manager_id INT,
    store_id   INT,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(id),
    CONSTRAINT fk_employees_store   FOREIGN KEY (store_id)   REFERENCES stores(id)
);

-- ------------------------------------------------------------
-- bank / ledger
-- ------------------------------------------------------------
CREATE TABLE bank (
    ref    VARCHAR(20) PRIMARY KEY,
    amount DECIMAL(10,2),
    CONSTRAINT fk_bank_ref FOREIGN KEY (ref) REFERENCES refs(ref)
);

CREATE TABLE ledger (
    ref    VARCHAR(20) PRIMARY KEY,
    amount DECIMAL(10,2),
    CONSTRAINT fk_ledger_ref FOREIGN KEY (ref) REFERENCES refs(ref)
);

-- ------------------------------------------------------------
-- sizes / colors / mains / drinks (cross join demo + linked)
-- ------------------------------------------------------------
CREATE TABLE sizes (
    size     VARCHAR(10) PRIMARY KEY,
    store_id INT,
    CONSTRAINT fk_sizes_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE colors (
    color    VARCHAR(20) PRIMARY KEY,
    store_id INT,
    CONSTRAINT fk_colors_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE mains (
    name     VARCHAR(50) PRIMARY KEY,
    store_id INT,
    CONSTRAINT fk_mains_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE drinks (
    name     VARCHAR(50) PRIMARY KEY,
    store_id INT,
    CONSTRAINT fk_drinks_store FOREIGN KEY (store_id) REFERENCES stores(id)
);

-- ------------------------------------------------------------
-- orders_u / order_items_u (USING / NATURAL JOIN)
-- ------------------------------------------------------------
CREATE TABLE orders_u (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    amount      DECIMAL(10,2),
    CONSTRAINT fk_orders_u_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items_u (
    order_id   INT,
    product_id INT,
    qty        INT,
    CONSTRAINT fk_items_u_order   FOREIGN KEY (order_id)   REFERENCES orders_u(order_id),
    CONSTRAINT fk_items_u_product FOREIGN KEY (product_id) REFERENCES products(id)
);

-- ============================================================
-- SAMPLE DATA (parent tables first)
-- ============================================================
INSERT INTO customers (id,name,email,city,store_id) VALUES
 (1,'Alice','alice@example.com','New York',1),
 (2,'Bob','bob@example.com','Los Angeles',1),
 (3,'Sana','sana@example.com','New York',1);

INSERT INTO products (id,title,store_id) VALUES
 (1,'Widget',1),(2,'Gadget',1),(3,'Gizmo',1);

-- self FK: Boss pehle, phir baqi
INSERT INTO employees (id,name,manager_id,store_id) VALUES (1,'Boss',NULL,1);
INSERT INTO employees (id,name,manager_id,store_id) VALUES
 (2,'Alice',1,1),(3,'Bob',1,1),(4,'Carlos',2,1);

INSERT INTO courses (id,title,store_id) VALUES
 (10,'SQL Basics',1),(20,'Joins Deep Dive',1);

INSERT INTO students (id,name,store_id) VALUES
 (1,'Alice',1),(2,'Bob',1),(3,'Carlos',1);

INSERT INTO orders (id,customer_id,amount,status) VALUES
 (101,1,150.00,'shipped'),
 (102,1,80.00,'pending'),
 (103,2,200.00,'shipped'),
 (104,NULL,50.00,'pending');   -- pehle orphan 999 tha; NULL se FK valid + right-join demo

INSERT INTO order_items (order_id,product_id,qty) VALUES
 (101,1,2),(101,2,1),(103,3,5);

INSERT INTO invoices (id,order_id,amount) VALUES
 (1,101,100.00),(2,103,200.00),(3,102,300.00);

INSERT INTO payments (id,invoice_id,amount) VALUES
 (1,1,100.00),(2,2,200.00),(3,NULL,50.00);  -- pehle orphan 99 tha; NULL se FK valid

INSERT INTO enrollments (student_id,course_id) VALUES
 (1,10),(1,20),(2,10);

INSERT INTO bank (ref,amount) VALUES ('A',100),('B',200),('C',300);
INSERT INTO ledger (ref,amount) VALUES ('B',200),('C',300),('D',400);

INSERT INTO sizes  (size,store_id)  VALUES ('S',1),('M',1),('L',1);
INSERT INTO colors (color,store_id) VALUES ('red',1),('blue',1);
INSERT INTO mains  (name,store_id)  VALUES ('Pasta',1),('Steak',1),('Salad',1);
INSERT INTO drinks (name,store_id)  VALUES ('Water',1),('Soda',1),('Tea',1);

INSERT INTO orders_u (order_id,customer_id,amount) VALUES
 (101,1,150),(102,1,80),(103,2,200);

INSERT INTO order_items_u (order_id,product_id,qty) VALUES
 (101,1,2),(101,2,1),(103,3,5);

-- ============================================================
-- VERIFY
-- ============================================================
SELECT DATABASE();
SHOW TABLES;
SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS orders FROM orders;

-- ============================================================
-- JOIN QUERIES (slides 7–30)
-- ============================================================

-- Slide 7 / 9: INNER JOIN
SELECT c.name, o.amount
FROM customers c
INNER JOIN orders o ON o.customer_id = c.id;

-- Slide 10: INNER JOIN in practice
SELECT o.id, c.name, c.email
FROM orders o
INNER JOIN customers c ON c.id = o.customer_id
WHERE o.status = 'shipped';

-- Slide 11: LEFT JOIN
SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id;

-- Slide 12: LEFT JOIN in practice
SELECT s.name, e.course_id
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.id;

-- Slide 13-14: Anti-join
SELECT c.name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE o.id IS NULL;

SELECT c.email
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE o.id IS NULL;

-- Slide 15: RIGHT JOIN (order 104 shows NULL name)
SELECT c.name, o.amount
FROM customers c
RIGHT JOIN orders o ON o.customer_id = c.id;

-- Slide 16: RIGHT JOIN in practice (payment 3 has NULL invoice)
SELECT p.id, p.amount, i.id
FROM invoices i
RIGHT JOIN payments p ON p.invoice_id = i.id
WHERE i.id IS NULL;

-- Slide 17: FULL OUTER JOIN emulation
SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
UNION
SELECT c.name, o.amount
FROM customers c
RIGHT JOIN orders o ON o.customer_id = c.id;

-- Slide 18: FULL OUTER JOIN with USING
SELECT b.ref, l.ref
FROM bank b
LEFT JOIN ledger l USING (ref)
UNION
SELECT b.ref, l.ref
FROM bank b
RIGHT JOIN ledger l USING (ref);

-- Slide 19: CROSS JOIN
SELECT s.size, c.color
FROM sizes s
CROSS JOIN colors c;

-- Slide 20: CROSS JOIN in practice
SELECT m.name AS main, d.name AS drink
FROM mains m
CROSS JOIN drinks d;

-- Slide 21: SELF JOIN
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;

-- Slide 22: SELF JOIN in practice
SELECT a.name AS cust_1, b.name AS cust_2, a.city
FROM customers a
JOIN customers b
  ON a.city = b.city
 AND a.id < b.id;

-- Slide 23: Joining multiple tables
SELECT c.name, o.id AS order_id, p.title, oi.qty
FROM customers c
JOIN orders o       ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p     ON p.id = oi.product_id;

-- Slide 24: USING and NATURAL JOIN
SELECT * FROM orders_u JOIN order_items_u USING (order_id);
SELECT * FROM orders_u NATURAL JOIN order_items_u;

-- Slide 25: JOIN with GROUP BY
SELECT c.name,
       COUNT(o.id) AS orders,
       COALESCE(SUM(o.amount), 0) AS total
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.name;

-- Slide 26: Condition in ON (keeps Sana)
SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o
  ON o.customer_id = c.id
 AND o.amount > 100;

-- Slide 26: Condition in WHERE (Sana removed)
SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o
  ON o.customer_id = c.id
WHERE o.amount > 100;

-- Slide 27: Common mistakes
SELECT * FROM customers JOIN orders;   -- missing ON = cross join (12 rows)

-- Ye line jaan bujh kar error deti hai (ambiguous column id). Demo ke liye comment:
-- SELECT id FROM customers c JOIN orders o ON o.customer_id = c.id;

SELECT NULL = NULL AS normal_equal, NULL <=> NULL AS null_safe;

SELECT COUNT(*) AS rows_after_join,
       COUNT(DISTINCT c.id) AS real_customers
FROM customers c
JOIN orders o ON o.customer_id = c.id;

-- Slide 28: Performance
CREATE INDEX idx_orders_customer ON orders (customer_id);

EXPLAIN
SELECT c.name, o.amount
FROM customers c
JOIN orders o ON o.customer_id = c.id;

-- Slide 29: How MySQL runs a JOIN
EXPLAIN FORMAT=TREE
SELECT c.name, o.amount
FROM customers c
JOIN orders o ON o.customer_id = c.id;

SELECT c.name, o.amount
FROM customers c
STRAIGHT_JOIN orders o ON o.customer_id = c.id;

-- Slide 30: Best practice
SELECT c.name, o.amount FROM customers c, orders o
WHERE o.customer_id = c.id;      -- old style

SELECT c.name, o.amount FROM customers c
JOIN orders o ON o.customer_id = c.id;   -- preferred

-- ============================================================
-- BONUS: "TOTAL JOIN" — many tables in one query
-- ============================================================
SELECT s.name AS store,
       c.name AS customer,
       o.id   AS order_id,
       p.title AS product,
       oi.qty,
       i.id   AS invoice_id,
       pay.id AS payment_id,
       e.name AS employee,
       m.name AS manager
FROM stores s
JOIN customers c      ON c.store_id = s.id
JOIN orders o         ON o.customer_id = c.id
JOIN order_items oi   ON oi.order_id = o.id
JOIN products p       ON p.id = oi.product_id
LEFT JOIN invoices i  ON i.order_id = o.id
LEFT JOIN payments pay ON pay.invoice_id = i.id
LEFT JOIN employees e ON e.store_id = s.id
LEFT JOIN employees m ON m.id = e.manager_id;