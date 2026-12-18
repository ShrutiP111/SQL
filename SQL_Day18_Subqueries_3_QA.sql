-- SQL Day 18: Subqueries
-- 3 Practice Questions with Answers
-- Database: MySQL 8.0+
--
-- Sample table:
-- Employees(EmployeeID, EmployeeName, Department, Salary, City)

-- Question 1:
-- Find employees whose salary is greater than the average salary
-- of all employees.

SELECT EmployeeID, EmployeeName, Department, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- Question 2:
-- Find employees who work in the same department as 'Rahul'.

SELECT EmployeeID, EmployeeName, Department
FROM Employees
WHERE Department = (
    SELECT Department
    FROM Employees
    WHERE EmployeeName = 'Rahul'
);


-- Question 3:
-- Find the employee(s) who receive the highest salary in each department.
-- This is a correlated subquery.

SELECT e.EmployeeID, e.EmployeeName, e.Department, e.Salary
FROM Employees e
WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM Employees e2
    WHERE e2.Department = e.Department
);


-- Quick Notes:
-- 1. A subquery is a query written inside another SQL query.
-- 2. A subquery is enclosed in parentheses.
-- 3. AVG() calculates the average value.
-- 4. MAX() returns the maximum value.
-- 5. A correlated subquery refers to columns from the outer query.
