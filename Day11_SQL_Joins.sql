-- SQL DAY 11: JOINS IN MYSQL
-- Topics: INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN, SELF JOIN

CREATE DATABASE IF NOT EXISTS day11_practice;
USE day11_practice;

DROP TABLE IF EXISTS projects;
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
    manager_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales'), (5, 'Marketing');

INSERT INTO employees VALUES
(101, 'Rahul', 50000, 1, NULL),
(102, 'Priya', 42000, 2, 101),
(103, 'Amit', 60000, 1, 101),
(104, 'Sneha', 55000, 3, 101),
(105, 'Karan', 40000, 4, 103),
(106, 'Neha', 45000, 2, 102),
(107, 'Rohan', 48000, NULL, 101);

SELECT * FROM departments;
SELECT * FROM employees;

-- 1. INNER JOIN: only matching rows
SELECT e.employee_id, e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 2. LEFT JOIN: all employees, with matching department if available
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

-- 3. RIGHT JOIN: all departments, including departments without employees
SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id;

-- 4. CROSS JOIN: every possible employee-department combination
SELECT e.employee_name, d.department_name
FROM employees e
CROSS JOIN departments d;

-- 5. SELF JOIN: employees with their manager names
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 6. Employees working in the IT department
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

-- 7. Employees earning more than 45000 with department names
SELECT e.employee_name, e.salary, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > 45000;

-- 8. Employees ordered by salary from highest to lowest
SELECT e.employee_name, e.salary, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- Create a Projects table for a multiple-table JOIN
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    employee_id INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO projects VALUES
(201, 'Website Development', 101),
(202, 'Employee Portal', 103),
(203, 'Payroll System', 104),
(204, 'Sales Dashboard', 105);

-- 9. Employee names, departments, and project names
SELECT e.employee_name, d.department_name, p.project_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
INNER JOIN projects p ON e.employee_id = p.employee_id;

-- 10. Count employees in each department
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 11. Total salary in each department
SELECT d.department_name, SUM(e.salary) AS total_salary
FROM departments d
INNER JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 12. Employees not assigned to any department
SELECT e.employee_id, e.employee_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- 13. Departments without employees
SELECT d.department_id, d.department_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- PRACTICE QUESTIONS
-- Q1. Display employee names with department names using INNER JOIN.
-- Q2. Display all employees and their departments using LEFT JOIN.
-- Q3. Display all departments and their employees using RIGHT JOIN.
-- Q4. Display employee names and manager names using SELF JOIN.
-- Q5. Find employees working in the HR department.
-- Q6. Find employees earning more than 45000 with department names.
-- Q7. Count employees in each department.
-- Q8. Find departments without employees.
-- Q9. Display employee names with their project names.
-- Q10. Find total salary department-wise using JOIN and GROUP BY.

-- QUICK REVISION
-- INNER JOIN: matching rows from both tables.
-- LEFT JOIN: all rows from the left table and matching right rows.
-- RIGHT JOIN: all rows from the right table and matching left rows.
-- CROSS JOIN: every possible combination.
-- SELF JOIN: a table joined with itself.
-- ON: specifies the matching condition.
-- END OF SQL DAY 11
