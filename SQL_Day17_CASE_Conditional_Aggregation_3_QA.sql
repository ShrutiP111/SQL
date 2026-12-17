SELECT
    EmployeeName,
    Salary,
    CASE
        WHEN Salary >= 70000 THEN 'High Salary'
        WHEN Salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SalaryCategory
FROM Employees;


-- Question 2:
-- Display employee name and a bonus amount:
-- 10% of salary for IT employees, 8% for HR employees,
-- and 5% for all other departments.

SELECT
    EmployeeName,
    Department,
    Salary,
    CASE
        WHEN Department = 'IT' THEN Salary * 0.10
        WHEN Department = 'HR' THEN Salary * 0.08
        ELSE Salary * 0.05
    END AS Bonus
FROM Employees;


-- Question 3:
-- Show each department with the number of employees earning
-- at least 50000 and the number earning below 50000.

SELECT
    Department,
    SUM(CASE WHEN Salary >= 50000 THEN 1 ELSE 0 END) AS Employees_50000_Or_More,
    SUM(CASE WHEN Salary < 50000 THEN 1 ELSE 0 END) AS Employees_Below_50000
FROM Employees
GROUP BY Department;
