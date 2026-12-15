-- SQL DAY 15: EXTRA CTE PRACTICE | 5 QUESTIONS WITH ANSWERS
-- MySQL 8.0+
CREATE TABLE Employees_Extra (
 emp_id INT PRIMARY KEY, emp_name VARCHAR(50),
 department VARCHAR(30), salary DECIMAL(10,2), city VARCHAR(30)
);
INSERT INTO Employees_Extra VALUES
(1,'Amit','IT',50000,'Pune'),(2,'Sneha','HR',40000,'Mumbai'),
(3,'Rahul','IT',65000,'Pune'),(4,'Priya','Finance',55000,'Nagpur'),
(5,'Neha','HR',45000,'Pune'),(6,'Karan','IT',70000,'Mumbai'),
(7,'Meera','Finance',60000,'Pune'),(8,'Rohit','Sales',35000,'Nagpur');

-- Q1. Display IT department employees using a CTE.
-- Answer:
WITH IT_Employees AS (
 SELECT * FROM Employees_Extra WHERE department = 'IT'
)
SELECT * FROM IT_Employees;

-- Q2. Display employees earning above 50000, highest salary first.
-- Answer:
WITH High_Salary AS (
 SELECT emp_name, salary FROM Employees_Extra WHERE salary > 50000
)
SELECT * FROM High_Salary ORDER BY salary DESC;

-- Q3. Calculate total salary paid by each department.
-- Answer:
WITH Department_Total AS (
 SELECT department, SUM(salary) AS total_salary
 FROM Employees_Extra GROUP BY department
)
SELECT * FROM Department_Total ORDER BY total_salary DESC;

-- Q4. Find the highest-paid employee in each department.
-- Answer:
WITH Department_Max AS (
 SELECT department, MAX(salary) AS max_salary
 FROM Employees_Extra GROUP BY department
)
SELECT e.emp_name, e.department, e.salary
FROM Employees_Extra e
JOIN Department_Max d
 ON e.department = d.department AND e.salary = d.max_salary
ORDER BY e.department;

-- Q5. Count employees in each city; show cities with more than two employees.
-- Answer:
WITH City_Count AS (
 SELECT city, COUNT(*) AS employee_count
 FROM Employees_Extra GROUP BY city
)
SELECT * FROM City_Count
WHERE employee_count > 2 ORDER BY employee_count DESC;

-- Notes: CTEs are named temporary result sets defined with WITH.
-- Multiple CTEs are separated by commas. MySQL supports CTEs from 8.0.
