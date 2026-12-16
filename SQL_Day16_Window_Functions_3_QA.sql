-- SQL DAY 16: WINDOW FUNCTIONS (MySQL 8.0+)
-- Topics: ROW_NUMBER(), RANK(), DENSE_RANK(), PARTITION BY

CREATE TABLE Employee_Window (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO Employee_Window VALUES
(1,'Amit','IT',50000),
(2,'Sneha','HR',40000),
(3,'Rahul','IT',65000),
(4,'Priya','Finance',55000),
(5,'Neha','HR',45000),
(6,'Karan','IT',70000),
(7,'Meera','Finance',60000),
(8,'Rohit','IT',65000);

-- Q1. Display employee name, department, salary, and row number
--     ordered by salary from highest to lowest.
-- Answer:
SELECT emp_name, department, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM Employee_Window;

-- Q2. Rank employees by salary within each department using RANK().
-- Answer:
SELECT emp_name, department, salary,
       RANK() OVER (
           PARTITION BY department
           ORDER BY salary DESC
       ) AS salary_rank
FROM Employee_Window;

-- Q3. Rank employees within each department using DENSE_RANK().
-- Answer:
SELECT emp_name, department, salary,
       DENSE_RANK() OVER (
           PARTITION BY department
           ORDER BY salary DESC
       ) AS dense_salary_rank
FROM Employee_Window;

-- IMPORTANT NOTES:
-- ROW_NUMBER(): assigns a unique sequential number to every row.
-- RANK(): ties share a rank; the next rank may have a gap.
-- DENSE_RANK(): ties share a rank; the next rank has no gap.
-- PARTITION BY: divides rows into groups for window calculations.
-- ORDER BY inside OVER(): defines the order used by the function.
-- MySQL supports window functions from version 8.0.
--
-- PRACTICE: Change salaries and observe how the rankings change.
