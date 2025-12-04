CREATE DATABASE products;
USE products;

-- TABLES
CREATE TABLE customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(30),
    customer_phone VARCHAR(20)
);

CREATE TABLE products_1(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    product_price INT
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products_1(product_id)
);

-- INSERT DATA
INSERT INTO customers (customer_name, customer_phone) VALUES 
('Arun', '9876543210'),
('Divya', '9123456780'),
('Karthik', '9001234567'),
('Meena', '8098765432'),
('Suresh', '8899776655');

INSERT INTO products_1 (product_name, product_price) VALUES 
('Laptop', 55000),
('Keyboard', 1200),
('Mouse', 600),
('Monitor', 9000),
('Headphones', 1500);

INSERT INTO orders (customer_id, product_id, order_date) VALUES
(1, 1, '2025-01-10'),
(2, 3, '2025-01-12'),
(1, 4, '2025-01-15'),
(4, 2, '2025-01-20'),
(5, 5, '2025-01-25');

-- STUDENT SECTION
CREATE TABLE student (
   student_id INT PRIMARY KEY AUTO_INCREMENT,
   student_name VARCHAR(20)
);

CREATE TABLE course (
   course_id INT PRIMARY KEY AUTO_INCREMENT,
   course_name VARCHAR(100),
   teacher VARCHAR(100)
);

CREATE TABLE student_course (
   student_id INT,
   course_id INT,
   FOREIGN KEY (student_id) REFERENCES student(student_id),
   FOREIGN KEY (course_id) REFERENCES course(course_id)
);

-- FINAL JOIN QUERIES
SELECT 
    c.customer_name, 
    p.product_name, 
    o.order_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products_1 p ON o.product_id = p.product_id;

SELECT 
    c.customer_phone,
    p.product_price
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products_1 p ON o.product_id = p.product_id;

SELECT 
    c.customer_name,
    p.product_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN products_1 p ON o.product_id = p.product_id;

SELECT 
    s.student_name,
    c.course_name,
    c.teacher
FROM student s
INNER JOIN student_course sc ON s.student_id = sc.student_id
INNER JOIN course c ON sc.course_id = c.course_id;
