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
