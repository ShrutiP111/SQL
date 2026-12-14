
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO Employees (emp_id, emp_name, department, salary) VALUES
(1, 'Amit', 'IT', 50000),
(2, 'Sneha', 'HR', 40000),
(3, 'Rahul', 'IT', 65000),
(4, 'Priya', 'Finance', 55000),
(5, 'Neha', 'HR', 45000),
(6, 'Karan', 'IT', 70000);

-- ------------------------------------------------------------
-- Q1. Display employees whose salary is greater than 50000
--     using a CTE.
-- ------------------------------------------------------------

-- Answer:
WITH HighSalaryEmployees AS (
    SELECT emp_id, emp_name, department, salary
    FROM Employees
    WHERE salary > 50000
)
SELECT *
FROM HighSalaryEmployees;

-- Expected rows: Rahul, Priya, Karan


-- ------------------------------------------------------------
-- Q2. Find the average salary of each department using a CTE,
--     then display only departments whose average salary
--     is greater than 50000.
-- ------------------------------------------------------------

-- Answer:
WITH DepartmentAverage AS (
    SELECT department, AVG(salary) AS average_salary
    FROM Employees
    GROUP BY department
)
SELECT department, average_salary
FROM DepartmentAverage
WHERE average_salary > 50000;

-- Expected row: IT (average salary = 61666.67)


-- ------------------------------------------------------------
-- Q3. Use two CTEs:
--     (a) calculate the average salary of each department;
--     (b) display employees who earn more than their
--         department's average salary.
-- ------------------------------------------------------------

-- Answer:
WITH DepartmentAverage AS (
    SELECT department, AVG(salary) AS average_salary
    FROM Employees
    GROUP BY department
),
AboveAverageEmployees AS (
    SELECT e.emp_id, e.emp_name, e.department, e.salary,
           d.average_salary
    FROM Employees e
    JOIN DepartmentAverage d
      ON e.department = d.department
    WHERE e.salary > d.average_salary
)
SELECT *
FROM AboveAverageEmployees
ORDER BY department, salary DESC;




