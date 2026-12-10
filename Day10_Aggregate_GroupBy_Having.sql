
-- 1. Create and use a database
CREATE DATABASE IF NOT EXISTS day10_practice;
USE day10_practice;

-- 2. Create a sample table
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10, 2),
    city VARCHAR(30)
);

-- 3. Insert sample records
INSERT INTO employees
(employee_id, employee_name, department, salary, city)
VALUES
(1, 'Rahul', 'IT', 45000, 'Pune'),
(2, 'Priya', 'HR', 38000, 'Mumbai'),
(3, 'Amit', 'IT', 52000, 'Pune'),
(4, 'Sneha', 'Finance', 61000, 'Nagpur'),
(5, 'Karan', 'Sales', 42000, 'Mumbai'),
(6, 'Neha', 'HR', 47500, 'Pune'),
(7, 'Rohan', 'Finance', 58000, 'Nagpur'),
(8, 'Pooja', 'IT', 55000, 'Mumbai'),
(9, 'Akash', 'Sales', 39000, 'Pune'),
(10, 'Isha', 'HR', 43000, 'Nagpur');

-- View all records
SELECT * FROM employees;


-- =========================================================
-- PART A: AGGREGATE FUNCTIONS
-- Aggregate functions perform calculations on multiple rows.
-- =========================================================

-- 4. COUNT(): Count the total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 5. SUM(): Calculate the total salary
SELECT SUM(salary) AS total_salary
FROM employees;

-- 6. AVG(): Calculate the average salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- 7. MAX(): Find the highest salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 8. MIN(): Find the lowest salary
SELECT MIN(salary) AS lowest_salary
FROM employees;


-- =========================================================
-- PART B: GROUP BY
-- GROUP BY groups rows that have the same values.
-- =========================================================

-- 9. Count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;

-- 10. Find the total salary in each department
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- 11. Find the average salary in each department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- 12. Find the highest salary in each department
SELECT department, MAX(salary) AS highest_salary
FROM employees
GROUP BY department;

-- 13. Find the lowest salary in each department
SELECT department, MIN(salary) AS lowest_salary
FROM employees
GROUP BY department;

-- 14. Count employees in each city
SELECT city, COUNT(*) AS employee_count
FROM employees
GROUP BY city;


-- =========================================================
-- PART C: HAVING
-- HAVING filters grouped results.
-- =========================================================

-- 15. Display departments having more than 2 employees
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

-- 16. Display departments where average salary is greater than 45000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 45000;

-- 17. Display cities having at least 3 employees
SELECT city, COUNT(*) AS employee_count
FROM employees
GROUP BY city
HAVING COUNT(*) >= 3;


-- =========================================================
-- PART D: WHERE, GROUP BY AND HAVING TOGETHER
-- WHERE filters rows before grouping.
-- HAVING filters groups after grouping.
-- =========================================================

-- 18. Find the average salary by department for employees
--     whose salary is greater than 40000
SELECT department, AVG(salary) AS average_salary
FROM employees
WHERE salary > 40000
GROUP BY department;

-- 19. Find departments with average salary above 45000,
--     considering employees from Pune only
SELECT department, AVG(salary) AS average_salary
FROM employees
WHERE city = 'Pune'
GROUP BY department
HAVING AVG(salary) > 45000;

-- 20. Count employees in each department and sort
--     from highest employee count to lowest
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC;


-- =========================================================
-- PART E: PRACTICAL QUERIES
-- =========================================================

-- 21. Find the total number of employees in the IT department
SELECT COUNT(*) AS it_employee_count
FROM employees
WHERE department = 'IT';

-- 22. Find the total salary paid to employees in Pune
SELECT SUM(salary) AS pune_total_salary
FROM employees
WHERE city = 'Pune';

-- 23. Find the department with the highest average salary
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC
LIMIT 1;

-- 24. Display departments with total salary greater than 100000
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) > 100000;

