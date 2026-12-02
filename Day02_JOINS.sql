-- =========================================================
-- SQL DAILY PRACTICE - DAY 02
-- Topic: SQL JOINS
-- Database: MySQL
-- File: Day02_JOINS.sql
-- =========================================================

-- 1. Create and select a database
CREATE DATABASE IF NOT EXISTS SQL_Daily_Practice;
USE SQL_Daily_Practice;

-- 2. Create sample tables
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2),
    department_id INT,
    manager_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 3. Insert sample data
INSERT INTO Departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

INSERT INTO Employees
(employee_id, employee_name, salary, department_id, manager_id) VALUES
(101, 'Amit', 45000, 1, NULL),
(102, 'Priya', 52000, 1, 101),
(103, 'Rahul', 38000, 2, NULL),
(104, 'Sneha', 60000, 3, NULL),
(105, 'Neha', 42000, 2, 103),
(106, 'Karan', 50000, NULL, NULL);

-- 4. INNER JOIN
-- Returns only rows that have matching values in both tables.
SELECT
    Employees.employee_id,
    Employees.employee_name,
    Departments.department_name
FROM Employees
INNER JOIN Departments
    ON Employees.department_id = Departments.department_id;

-- 5. LEFT JOIN
-- Returns every employee, including employees without a department.
SELECT
    Employees.employee_name,
    Departments.department_name
FROM Employees
LEFT JOIN Departments
    ON Employees.department_id = Departments.department_id;

-- 6. RIGHT JOIN
-- Returns every department, including departments without employees.
SELECT
    Employees.employee_name,
    Departments.department_name
FROM Employees
RIGHT JOIN Departments
    ON Employees.department_id = Departments.department_id;

-- 7. JOIN with table aliases
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM Employees AS e
INNER JOIN Departments AS d
    ON e.department_id = d.department_id;

-- 8. JOIN with a WHERE condition
-- Find employees who work in the IT department.
SELECT
    e.employee_name,
    d.department_name
FROM Employees e
INNER JOIN Departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

-- 9. JOIN with ORDER BY
-- Display employees and their departments, sorted by salary (highest first).
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM Employees e
LEFT JOIN Departments d
    ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- 10. SELF JOIN
-- A self join joins a table with itself.
-- Show each employee and their manager, where a manager is recorded.
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM Employees e
LEFT JOIN Employees m
    ON e.manager_id = m.employee_id;

-- =========================================================
-- PRACTICE QUESTIONS
-- Try to write the queries yourself before checking solutions.
-- =========================================================

-- Q1. Display employee names and their department names using INNER JOIN.

-- Q2. Display all employees, even if they do not belong to a department.

-- Q3. Display all departments, even if no employee works in them.

-- Q4. Find the names of employees who work in the HR department.

-- Q5. Display employee name, department name, and salary in descending
--     order of salary.

-- Q6. Display each employee's name and their manager's name using SELF JOIN.

-- =========================================================
-- END OF DAY 02
-- =========================================================
