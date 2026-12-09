-- Sample tables:
-- Employees(employee_id, employee_name, department_id, salary, city)
-- Departments(department_id, department_name)

-- 1. Display employees whose salary is greater than the average salary.
SELECT *
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- 2. Find the employee(s) receiving the highest salary.
SELECT *
FROM Employees
WHERE salary = (SELECT MAX(salary) FROM Employees);

-- 3. Display employees who work in the IT department.
SELECT *
FROM Employees
WHERE department_id = (
    SELECT department_id
    FROM Departments
    WHERE department_name = 'IT'
);

-- 4. Find employees whose salary is less than the average salary of their department.
SELECT *
FROM Employees e
WHERE salary < (
    SELECT AVG(salary)
    FROM Employees
    WHERE department_id = e.department_id
);

-- 5. Display departments that have at least one employee.
SELECT *
FROM Departments d
WHERE EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.department_id = d.department_id
);

-- 6. Display departments that do not have any employees.
SELECT *
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.department_id = d.department_id
);

-- 7. Find the second-highest distinct salary.
SELECT MAX(salary) AS second_highest_salary
FROM Employees
WHERE salary < (SELECT MAX(salary) FROM Employees);

-- 8. Display employees who earn more than the average salary in Pune.
SELECT *
FROM Employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
    WHERE city = 'Pune'
);

-- 9. Find the department with the highest average salary.
SELECT department_id
FROM Employees
GROUP BY department_id
HAVING AVG(salary) = (
    SELECT MAX(avg_salary)
    FROM (
        SELECT AVG(salary) AS avg_salary
        FROM Employees
        GROUP BY department_id
    ) AS department_averages
);

-- 10. Display employees who belong to departments located in the department list.
SELECT *
FROM Employees
WHERE department_id IN (
    SELECT department_id
    FROM Departments
);
