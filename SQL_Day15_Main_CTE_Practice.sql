-- SQL DAY 15: COMMON TABLE EXPRESSIONS (CTEs) | MySQL 8.0+
CREATE TABLE Employees (
 emp_id INT PRIMARY KEY, emp_name VARCHAR(50),
 department VARCHAR(30), salary DECIMAL(10,2)
);
INSERT INTO Employees VALUES
(1,'Amit','IT',50000),(2,'Sneha','HR',40000),
(3,'Rahul','IT',65000),(4,'Priya','Finance',55000),
(5,'Neha','HR',45000),(6,'Karan','IT',70000);

-- Q1. Display employees earning more than 50000 using a CTE.
-- Answer:
WITH HighSalaryEmployees AS (
 SELECT * FROM Employees WHERE salary > 50000
)
SELECT * FROM HighSalaryEmployees;

-- Q2. Show departments whose average salary is above 50000.
-- Answer:
WITH DepartmentAverage AS (
 SELECT department, AVG(salary) AS average_salary
 FROM Employees GROUP BY department
)
SELECT department, average_salary
FROM DepartmentAverage WHERE average_salary > 50000;

-- Q3. Display employees earning above their department average using two CTEs.
-- Answer:
WITH DepartmentAverage AS (
 SELECT department, AVG(salary) AS average_salary
 FROM Employees GROUP BY department
),
AboveAverageEmployees AS (
 SELECT e.emp_id, e.emp_name, e.department, e.salary, d.average_salary
 FROM Employees e
 JOIN DepartmentAverage d ON e.department = d.department
 WHERE e.salary > d.average_salary
)
SELECT * FROM AboveAverageEmployees ORDER BY department, salary DESC;

-- Notes: CTE = Common Table Expression. Define it with WITH.
-- A CTE is available only to the statement immediately following it.
-- MySQL supports CTEs from version 8.0.
