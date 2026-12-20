-- Tables:
-- Employees(EmployeeID, EmployeeName, DepartmentID, Salary)
-- Departments(DepartmentID, DepartmentName)
-- Projects(ProjectID, ProjectName, DepartmentID)

-- Q1. Find employees who belong to a department that exists in Departments.
-- Answer:
SELECT EmployeeID, EmployeeName, DepartmentID
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Departments d
    WHERE d.DepartmentID = e.DepartmentID
);


-- Q2. Find departments that have no projects.
-- Answer:
SELECT DepartmentID, DepartmentName
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM Projects p
    WHERE p.DepartmentID = d.DepartmentID
);


-- Q3. Find employees whose department has at least one other employee.
-- Answer:
SELECT EmployeeID, EmployeeName, DepartmentID
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Employees e2
    WHERE e2.DepartmentID = e.DepartmentID
      AND e2.EmployeeID <> e.EmployeeID
);


-- Q4. Find projects that are linked to an existing department.
-- Answer:
SELECT ProjectID, ProjectName, DepartmentID
FROM Projects p
WHERE EXISTS (
    SELECT 1
    FROM Departments d
    WHERE d.DepartmentID = p.DepartmentID
);


-- Q5. Find departments that have at least one employee earning more than 60000.
-- Answer:
SELECT DepartmentID, DepartmentName
FROM Departments d
WHERE EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.DepartmentID = d.DepartmentID
      AND e.Salary > 60000
);
