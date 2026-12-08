
-- 1. Create a sample table
CREATE DATABASE IF NOT EXISTS SQL_Day08;
USE SQL_Day08;

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);

-- 2. Insert sample records
INSERT INTO Employees
(employee_id, employee_name, department, email, salary, city)
VALUES
(1, 'Amit', 'IT', 'amit@example.com', 45000, 'Pune'),
(2, 'Priya', 'HR', 'priya@example.com', 40000, 'Mumbai'),
(3, 'Rahul', 'IT', 'rahul@example.com', 55000, 'Nagpur'),
(4, 'Sneha', 'Finance', 'sneha@example.com', 50000, 'Pune'),
(5, 'Neha', 'HR', 'neha@example.com', 42000, 'Chandrapur'),
(6, 'Karan', 'IT', 'karan@example.com', 60000, 'Mumbai');

SELECT * FROM Employees;


-- 3. Create a normal index
-- Useful when searching or sorting by department.
CREATE INDEX idx_department
ON Employees(department);

-- Query that can benefit from the index
SELECT *
FROM Employees
WHERE department = 'IT';


-- 4. Create an index on one column
CREATE INDEX idx_city
ON Employees(city);

SELECT *
FROM Employees
WHERE city = 'Pune';


-- 5. Create a UNIQUE index
-- A UNIQUE index does not allow duplicate values.
CREATE UNIQUE INDEX idx_employee_email
ON Employees(email);

SELECT *
FROM Employees
WHERE email = 'amit@example.com';

-- Example: This would fail because the email already exists.
-- INSERT INTO Employees
-- VALUES (7, 'Test User', 'IT', 'amit@example.com', 30000, 'Pune');


-- 6. Create a composite (multi-column) index
-- Column order matters. This index is useful for queries
-- filtering by department, or by department and city.
CREATE INDEX idx_department_city
ON Employees(department, city);

SELECT *
FROM Employees
WHERE department = 'IT'
  AND city = 'Mumbai';


-- 7. View indexes on a table
SHOW INDEX FROM Employees;


-- 8. Use EXPLAIN to inspect a query execution plan
EXPLAIN
SELECT *
FROM Employees
WHERE department = 'IT';


-- 9. Drop an index
DROP INDEX idx_city ON Employees;

-- Confirm remaining indexes
SHOW INDEX FROM Employees;


-- 10. More examples to practise
-- Create an index on salary.
CREATE INDEX idx_salary
ON Employees(salary);

-- Find employees with salary greater than 45000.
SELECT *
FROM Employees
WHERE salary > 45000;

-- Find employees from Pune in the IT department.
SELECT *
FROM Employees
WHERE department = 'IT'
  AND city = 'Pune';



