-- Sample tables:
-- Departments(DepartmentID, DepartmentName)
-- Employees(EmployeeID, EmployeeName, DepartmentID, Salary)
-- Projects(ProjectID, ProjectName, DepartmentID)

-- Question 1:
-- Display departments that have at least one employee.
SELECT d.DepartmentID, d.DepartmentName
FROM Departments d
WHERE EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.DepartmentID = d.DepartmentID
);


-- Question 2:
-- Display departments that do not have any employees.
SELECT d.DepartmentID, d.DepartmentName
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.DepartmentID = d.DepartmentID
);


-- Question 3:
-- Display employees who belong to a department that has at least one project.
SELECT e.EmployeeID, e.EmployeeName, e.DepartmentID
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Projects p
    WHERE p.DepartmentID = e.DepartmentID
);
