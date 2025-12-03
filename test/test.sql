USE company_db;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(60) NOT NULL UNIQUE,
    dept VARCHAR(40) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    joined_on DATE NOT NULL
);

INSERT INTO employees (id, name, dept, salary, joined_on) VALUES
(1, 'Sandeep', 'IT', 58000, '2025-01-05'),
(2, 'Meera', 'HR', 42000, '2025-01-18'),
(3, 'Prakash', 'Finance', 61000, '2025-02-02'),
(4, 'Nithya', 'Sales', 48000, '2025-02-19'),
(5, 'Arun Kumar', 'IT', 72000, '2025-02-25');

UPDATE employees
SET name = UPPER(name)
WHERE id = 2;

SELECT dept, SUM(salary) AS dept_total_salary
FROM employees
GROUP BY dept;

SELECT *
FROM employees
WHERE joined_on >= (CURDATE() - INTERVAL 30 DAY);

SELECT name, salary, ROUND(salary, 2) AS rounded_salary
FROM employees;

SELECT *
FROM employees
WHERE LENGTH(name) > 5;

SELECT dept, AVG(salary) AS avg_sal
FROM employees
GROUP BY dept
HAVING AVG(salary) > 50000;

UPDATE employees
SET salary = salary * 1.10
WHERE id IS NOT NULL;

ALTER TABLE employees
ADD COLUMN IF NOT EXISTS bonus INT DEFAULT 0;

SELECT name, joined_on, YEAR(joined_on) AS join_year
FROM employees
ORDER BY joined_on;
