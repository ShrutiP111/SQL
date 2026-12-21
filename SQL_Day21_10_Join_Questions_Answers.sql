-- SQL Day 21: 10 Join Practice Questions and Answers
-- Database: MySQL 8.0+
--
-- Sample tables:
-- Employees(EmployeeID, EmployeeName, DepartmentID, ManagerID, Salary, City)
-- Departments(DepartmentID, DepartmentName, Location)
-- Projects(ProjectID, ProjectName, DepartmentID)

-- Q1. Display employee names with their department names.
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;


-- Q2. Display all employees, including those without a department.
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;


-- Q3. Display all departments, including those without employees.
SELECT d.DepartmentID, d.DepartmentName, e.EmployeeName
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentID = e.DepartmentID;


-- Q4. Find employees who are not assigned to any matching department.
SELECT e.EmployeeID, e.EmployeeName
FROM Employees e
LEFT JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentID IS NULL;


-- Q5. Count the number of employees in each department.
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS EmployeeCount
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;


-- Q6. Display employees who work in the same location as their department.
SELECT e.EmployeeName, e.City, d.DepartmentName, d.Location
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE e.City = d.Location;


-- Q7. Display each employee's name along with their manager's name.
-- This is a self join.
SELECT e.EmployeeName AS Employee,
       m.EmployeeName AS Manager
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID;


-- Q8. Display projects with their department names.
SELECT p.ProjectName, d.DepartmentName
FROM Projects p
INNER JOIN Departments d
    ON p.DepartmentID = d.DepartmentID;


-- Q9. Find departments that have at least one project.
SELECT DISTINCT d.DepartmentID, d.DepartmentName
FROM Departments d
INNER JOIN Projects p
    ON d.DepartmentID = p.DepartmentID;


-- Q10. Display employee names, department names, and project names
-- for employees whose department is linked to a project.
SELECT e.EmployeeName, d.DepartmentName, p.ProjectName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
INNER JOIN Projects p
    ON d.DepartmentID = p.DepartmentID;


-- End of 10 SQL Join Practice Questions and Answers.
