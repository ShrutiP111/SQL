-- SQL Practice - Day 24
-- Topic: Window Functions
-- Sample table: Employees(employee_id, employee_name, department_id, salary, joining_date)

-- 1. Assign a row number to every employee.
SELECT employee_id, employee_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM Employees;

-- 2. Rank employees by salary (ties receive the same rank).
SELECT employee_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM Employees;

-- 3. Rank employees without gaps.
SELECT employee_name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM Employees;

-- 4. Rank employees separately within each department.
SELECT employee_name, department_id, salary,
       RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS department_rank
FROM Employees;

-- 5. Find the highest-paid employee in each department.
SELECT employee_id, employee_name, department_id, salary
FROM (
    SELECT employee_id, employee_name, department_id, salary,
           ROW_NUMBER() OVER (
               PARTITION BY department_id ORDER BY salary DESC
           ) AS rn
    FROM Employees
) AS ranked_employees
WHERE rn = 1;

-- 6. Show each employee's salary and their department's average salary.
SELECT employee_name, department_id, salary,
       AVG(salary) OVER (PARTITION BY department_id) AS department_avg_salary
FROM Employees;

-- 7. Calculate a running total of salaries by employee ID.
SELECT employee_id, employee_name, salary,
       SUM(salary) OVER (
           ORDER BY employee_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_salary_total
FROM Employees;

-- 8. Show the previous employee's salary using LAG().
SELECT employee_name, salary,
       LAG(salary) OVER (ORDER BY employee_id) AS previous_salary
FROM Employees;

-- 9. Show the next employee's salary using LEAD().
SELECT employee_name, salary,
       LEAD(salary) OVER (ORDER BY employee_id) AS next_salary
FROM Employees;

-- 10. Calculate the salary difference from the previous employee.
SELECT employee_name, salary,
       salary - LAG(salary) OVER (ORDER BY employee_id) AS salary_difference
FROM Employees;

-- Note: Create the Employees table with the listed columns before running these queries.
