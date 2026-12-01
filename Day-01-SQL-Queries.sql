-- SQL Day 1: Basic Queries

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    salary INT,
    city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Amit', 22, 25000, 'Pune'),
(2, 'Neha', 24, 30000, 'Mumbai'),
(3, 'Rahul', 25, 35000, 'Pune'),
(4, 'Priya', 23, 28000, 'Nagpur'),
(5, 'Sneha', 26, 40000, 'Mumbai');

-- 1. Display all employees
SELECT * FROM employees;

-- 2. Display employee names
SELECT name FROM employees;

-- 3. Find employees from Pune
SELECT * FROM employees
WHERE city = 'Pune';

-- 4. Find employees having salary greater than 30000
SELECT * FROM employees
WHERE salary > 30000;

-- 5. Find employees whose age is 25
SELECT * FROM employees
WHERE age = 25;

-- 6. Display employees in ascending order of salary
SELECT * FROM employees
ORDER BY salary ASC;

-- 7. Display employees in descending order of salary
SELECT * FROM employees
ORDER BY salary DESC;

-- 8. Find employees whose name starts with 'S'
SELECT * FROM employees
WHERE name LIKE 'S%';

-- 9. Find employees with salary between 25000 and 35000
SELECT * FROM employees
WHERE salary BETWEEN 25000 AND 35000;

-- 10. Display employees from Mumbai
SELECT * FROM employees
WHERE city = 'Mumbai';
