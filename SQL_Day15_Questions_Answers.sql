
CREATE TABLE Employees_Extra (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    city VARCHAR(30)
);

INSERT INTO Employees_Extra
    (emp_id, emp_name, department, salary, city)
VALUES
    (1, 'Amit', 'IT', 50000, 'Pune'),
    (2, 'Sneha', 'HR', 40000, 'Mumbai'),
    (3, 'Rahul', 'IT', 65000, 'Pune'),
    (4, 'Priya', 'Finance', 55000, 'Nagpur'),
    (5, 'Neha', 'HR', 45000, 'Pune'),
    (6, 'Karan', 'IT', 70000, 'Mumbai'),
    (7, 'Meera', 'Finance', 60000, 'Pune'),
    (8, 'Rohit', 'Sales', 35000, 'Nagpur');


-- ------------------------------------------------------------
-- Q1. Use a CTE to display employees who work in the IT
--     department.
-- ------------------------------------------------------------

-- Answer:
WITH IT_Employees AS (
    SELECT emp_id, emp_name, department, salary
    FROM Employees_Extra
    WHERE department = 'IT'
)
SELECT *
FROM IT_Employees;


-- ------------------------------------------------------------
-- Q2. Use a CTE to find employees earning more than 50000.
--     Display their names and salaries in descending order.
-- ------------------------------------------------------------

-- Answer:
WITH High_Salary AS (
    SELECT emp_name, salary
    FROM Employees_Extra
    WHERE salary > 50000
)
SELECT *
FROM High_Salary
ORDER BY salary DESC;


-- ------------------------------------------------------------
-- Q3. Use a CTE to calculate the total salary paid
--     by each department.
-- ------------------------------------------------------------

-- Answer:
WITH Department_Total AS (
    SELECT department, SUM(salary) AS total_salary
    FROM Employees_Extra
    GROUP BY department
)
SELECT department, total_salary
FROM Department_Total
ORDER BY total_salary DESC;


-- ------------------------------------------------------------
-- Q4. Use a CTE to find the highest-paid employee
--     in each department.
-- ------------------------------------------------------------

-- Answer:
WITH Department_Max AS (
    SELECT department, MAX(salary) AS max_salary
    FROM Employees_Extra
    GROUP BY department
)
SELECT e.emp_name, e.department, e.salary
FROM Employees_Extra e
JOIN Department_Max d
  ON e.department = d.department
 AND e.salary = d.max_salary
ORDER BY e.department;


-- ------------------------------------------------------------
-- Q5. Use a CTE to find the number of employees
--     in each city, and display only cities having
--     more than two employees.
-- ------------------------------------------------------------

-- Answer:
WITH City_Count AS (
    SELECT city, COUNT(*) AS employee_count
    FROM Employees_Extra
    GROUP BY city
)
SELECT city, employee_count
FROM City_Count
WHERE employee_count > 2
ORDER BY employee_count DESC;


