
-- File: Day04_GROUP_BY_HAVING.sql

CREATE DATABASE IF NOT EXISTS SQL_Daily_Practice;
USE SQL_Daily_Practice;

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);

INSERT INTO Employees
(employee_id, employee_name, department, salary, city)
VALUES
(101, 'Amit', 'IT', 45000, 'Pune'),
(102, 'Priya', 'IT', 55000, 'Mumbai'),
(103, 'Rahul', 'HR', 35000, 'Pune'),
(104, 'Sneha', 'Finance', 60000, 'Nagpur'),
(105, 'Neha', 'HR', 40000, 'Mumbai'),
(106, 'Karan', 'Finance', 50000, 'Pune'),
(107, 'Pooja', 'IT', 65000, 'Nagpur'),
(108, 'Rohit', 'Sales', 30000, 'Mumbai');

-- 1. Aggregate functions
SELECT COUNT(*) AS total_employees FROM Employees;
SELECT SUM(salary) AS total_salary FROM Employees;
SELECT AVG(salary) AS average_salary FROM Employees;
SELECT MIN(salary) AS minimum_salary FROM Employees;
SELECT MAX(salary) AS maximum_salary FROM Employees;

-- 2. GROUP BY: count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM Employees
GROUP BY department;

-- 3. Total salary by department
SELECT department, SUM(salary) AS total_department_salary
FROM Employees
GROUP BY department;

-- 4. Average salary by department
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department;

-- 5. Highest salary by department
SELECT department, MAX(salary) AS highest_salary
FROM Employees
GROUP BY department;

-- 6. HAVING: departments having more than one employee
SELECT department, COUNT(*) AS employee_count
FROM Employees
GROUP BY department
HAVING COUNT(*) > 1;

-- 7. Departments whose average salary is greater than 45000
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) > 45000;

-- 8. WHERE with GROUP BY: count employees earning above 40000
SELECT department, COUNT(*) AS employee_count
FROM Employees
WHERE salary > 40000
GROUP BY department;

-- 9. WHERE + GROUP BY + HAVING
SELECT department, COUNT(*) AS employee_count
FROM Employees
WHERE salary > 35000
GROUP BY department
HAVING COUNT(*) >= 2;

-- 10. ORDER BY with GROUP BY: highest average salary first
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department
ORDER BY average_salary DESC;

-- 11. GROUP BY multiple columns
SELECT department, city, COUNT(*) AS employee_count
FROM Employees
GROUP BY department, city
ORDER BY department, city;

