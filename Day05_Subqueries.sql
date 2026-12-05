

CREATE DATABASE IF NOT EXISTS SQL_Daily_Practice;
USE SQL_Daily_Practice;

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
    city VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales');

INSERT INTO Employees VALUES
(101, 'Amit', 45000, 1, 'Pune'),
(102, 'Priya', 55000, 1, 'Mumbai'),
(103, 'Rahul', 35000, 2, 'Pune'),
(104, 'Sneha', 60000, 3, 'Nagpur'),
(105, 'Neha', 40000, 2, 'Mumbai'),
(106, 'Karan', 50000, 3, 'Pune'),
(107, 'Pooja', 65000, 1, 'Nagpur'),
(108, 'Rohit', 30000, 4, 'Mumbai');

-- 1. Employees earning more than the average salary
SELECT employee_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- 2. Employee(s) with the highest salary
SELECT employee_name, salary
FROM Employees
WHERE salary = (SELECT MAX(salary) FROM Employees);

-- 3. Employee(s) with the lowest salary
SELECT employee_name, salary
FROM Employees
WHERE salary = (SELECT MIN(salary) FROM Employees);

-- 4. Employees working in IT or HR (IN subquery)
SELECT employee_name, department_id
FROM Employees
WHERE department_id IN (
    SELECT department_id
    FROM Departments
    WHERE department_name IN ('IT', 'HR')
);

-- 5. Departments with no employees (NOT IN)
SELECT department_name
FROM Departments
WHERE department_id NOT IN (
    SELECT department_id FROM Employees
    WHERE department_id IS NOT NULL
);

-- 6. Correlated subquery: employees earning above their department average
SELECT e.employee_name, e.salary, e.department_id
FROM Employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM Employees e2
    WHERE e2.department_id = e.department_id
);

-- 7. Subquery in SELECT: show overall average with each employee
SELECT employee_name, salary,
       (SELECT AVG(salary) FROM Employees) AS overall_average_salary
FROM Employees;

-- 8. Subquery in FROM: departments with average salary above 45000
SELECT department_id, average_salary
FROM (
    SELECT department_id, AVG(salary) AS average_salary
    FROM Employees
    GROUP BY department_id
) AS department_summary
WHERE average_salary > 45000;

-- 9. EXISTS: departments having at least one employee
SELECT d.department_name
FROM Departments d
WHERE EXISTS (
    SELECT 1 FROM Employees e
    WHERE e.department_id = d.department_id
);

-- 10. NOT EXISTS: departments having no employees
SELECT d.department_name
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1 FROM Employees e
    WHERE e.department_id = d.department_id
);




