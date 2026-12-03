

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);


INSERT INTO Employees
(employee_id, employee_name, department, salary, city)
VALUES
(1, 'Amit', 'IT', 45000, 'Pune'),
(2, 'Sneha', 'HR', 35000, 'Mumbai'),
(3, 'Rahul', 'IT', 55000, 'Pune'),
(4, 'Priya', 'Finance', 50000, 'Nagpur'),
(5, 'Neha', 'HR', 40000, 'Pune'),
(6, 'Karan', 'IT', 60000, 'Mumbai'),
(7, 'Pooja', 'Finance', 45000, 'Nagpur'),
(8, 'Rohit', 'Sales', 30000, 'Mumbai'),
(9, 'Anjali', 'Sales', 38000, 'Pune'),
(10, 'Vikas', 'IT', 50000, 'Nagpur');

-- View all records
SELECT * FROM Employees;


SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department;


-- Find the average salary of each department.
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department;


-- Find the maximum salary in each department.
SELECT department, MAX(salary) AS highest_salary
FROM Employees
GROUP BY department;


-- Find the minimum salary in each department.
SELECT department, MIN(salary) AS lowest_salary
FROM Employees
GROUP BY department;


-- Find the total salary paid by each department.
SELECT department, SUM(salary) AS total_salary
FROM Employees
GROUP BY department;


-- Count employees in each city.
SELECT city, COUNT(*) AS total_employees
FROM Employees
GROUP BY city;

-- Display departments having more than 2 employees.

SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department
HAVING COUNT(*) > 2;


-- Display departments whose average salary is greater than 45000.
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) > 45000;


-- Display cities having at least 3 employees.
SELECT city, COUNT(*) AS total_employees
FROM Employees
GROUP BY city
HAVING COUNT(*) >= 3;

-- whose salary is greater than 40000.
SELECT department, COUNT(*) AS total_employees
FROM Employees
WHERE salary > 40000
GROUP BY department;


-- Find departments with more than 1 employee
-- whose salary is greater than 40000.
SELECT department, COUNT(*) AS total_employees
FROM Employees
WHERE salary > 40000
GROUP BY department
HAVING COUNT(*) > 1;


-- Display departments by highest average salary first.
SELECT department, AVG(salary) AS average_salary
FROM Employees
GROUP BY department
ORDER BY average_salary DESC;




