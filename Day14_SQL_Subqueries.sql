-- SQL DAY 14: SUBQUERIES IN MYSQL
-- Topics: Single-row, multiple-row, correlated subqueries,
-- IN, NOT IN, EXISTS, NOT EXISTS, ANY, ALL, derived tables.

CREATE DATABASE IF NOT EXISTS day14_practice;
USE day14_practice;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(40)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    salary DECIMAL(10,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales');

INSERT INTO employees VALUES
(101, 'Rahul', 50000, 1),
(102, 'Priya', 42000, 2),
(103, 'Amit', 60000, 1),
(104, 'Sneha', 55000, 3),
(105, 'Karan', 40000, 4),
(106, 'Neha', 45000, 2),
(107, 'Rohan', 65000, 1),
(108, 'Pooja', 39000, 4);

SELECT * FROM departments;
SELECT * FROM employees;

-- 1. Employees earning more than the average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 2. Employee(s) receiving the highest salary
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 3. Employees receiving the minimum salary
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

-- 4. Employees in the same department as Rahul
SELECT employee_name, department_id
FROM employees
WHERE department_id = (
    SELECT department_id FROM employees WHERE employee_name = 'Rahul'
);

-- 5. Employees in IT or HR using IN
SELECT employee_name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id FROM departments
    WHERE department_name IN ('IT', 'HR')
);

-- 6. Employees not in IT or HR using NOT IN
SELECT employee_name, department_id
FROM employees
WHERE department_id NOT IN (
    SELECT department_id FROM departments
    WHERE department_name IN ('IT', 'HR')
);

-- 7. Departments whose average salary is above company average
SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > (SELECT AVG(salary) FROM employees);

-- 8. Employees earning more than their own department average
--    (correlated subquery)
SELECT e.employee_name, e.salary, e.department_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- 9. Departments with at least one employee (EXISTS)
SELECT d.department_id, d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1 FROM employees e
    WHERE e.department_id = d.department_id
);

-- 10. Departments with no employees (NOT EXISTS)
SELECT d.department_id, d.department_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1 FROM employees e
    WHERE e.department_id = d.department_id
);

-- 11. Employees earning more than ANY employee in HR
SELECT employee_name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary FROM employees
    WHERE department_id = (
        SELECT department_id FROM departments
        WHERE department_name = 'HR'
    )
);

-- 12. Employees earning more than ALL employees in HR
SELECT employee_name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary FROM employees
    WHERE department_id = (
        SELECT department_id FROM departments
        WHERE department_name = 'HR'
    )
);

-- 13. Derived table: department-wise average salary
SELECT department_id, average_salary
FROM (
    SELECT department_id, AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
) AS department_summary;

-- 14. Find the second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 15. Employees earning more than Rahul
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT salary FROM employees WHERE employee_name = 'Rahul'
);

-- 16. Employees in departments having more than one employee
SELECT employee_name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) > 1
);

-- PRACTICE QUESTIONS
-- Q1. Find employees earning more than the average salary.
-- Q2. Find employee(s) receiving the highest salary.
-- Q3. Find employees in IT using IN.
-- Q4. Find employees earning less than the average salary.
-- Q5. Find employees earning more than their department average.
-- Q6. Find departments with no employees using NOT EXISTS.
-- Q7. Find departments with employees using EXISTS.
-- Q8. Find the second-highest distinct salary using a subquery.
-- Q9. Find employees earning more than Priya.
-- Q10. Find departments whose average salary is above company average.

-- QUICK REVISION
-- Subquery: A query inside another query.
-- IN: Matches a value in a list returned by a subquery.
-- NOT IN: Excludes values in a returned list.
-- EXISTS: True if the subquery returns at least one row.
-- NOT EXISTS: True if the subquery returns no rows.
-- ANY: Comparison is true for at least one returned value.
-- ALL: Comparison is true for every returned value.
-- Correlated subquery: Refers to a column from the outer query.
-- END OF SQL DAY 14
