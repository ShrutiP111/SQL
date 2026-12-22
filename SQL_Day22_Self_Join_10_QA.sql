-- SQL Day 22: Self Join
-- 10 Practice Questions with Answers | MySQL 8.0+
-- Sample table: Employees(EmployeeID, EmployeeName, ManagerID, DepartmentID, Salary, City)
-- ManagerID refers to EmployeeID in the same Employees table.

-- Q1. Display each employee with their manager's name.
SELECT e.EmployeeName AS Employee, m.EmployeeName AS Manager
FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID;

-- Q2. Display only employees who have a manager.
SELECT e.EmployeeName AS Employee, m.EmployeeName AS Manager
FROM Employees e
INNER JOIN Employees m ON e.ManagerID = m.EmployeeID;

-- Q3. Find employees who do not have a manager.
SELECT e.EmployeeID, e.EmployeeName
FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.ManagerID IS NULL;

-- Q4. Find employees who earn more than their managers.
SELECT e.EmployeeName AS Employee, e.Salary AS EmployeeSalary,
       m.EmployeeName AS Manager, m.Salary AS ManagerSalary
FROM Employees e
INNER JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.Salary > m.Salary;

-- Q5. Display pairs of employees working in the same department.
-- EmployeeID < avoids duplicate pairs and matching a row with itself.
SELECT e1.EmployeeName AS Employee1, e2.EmployeeName AS Employee2,
       e1.DepartmentID
FROM Employees e1
INNER JOIN Employees e2
    ON e1.DepartmentID = e2.DepartmentID
   AND e1.EmployeeID < e2.EmployeeID;

-- Q6. Find employees who work in the same city as their manager.
SELECT e.EmployeeName AS Employee, e.City AS EmployeeCity,
       m.EmployeeName AS Manager, m.City AS ManagerCity
FROM Employees e
INNER JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.City = m.City;

-- Q7. Find pairs of employees who earn the same salary.
SELECT e1.EmployeeName AS Employee1, e2.EmployeeName AS Employee2,
       e1.Salary
FROM Employees e1
INNER JOIN Employees e2
    ON e1.Salary = e2.Salary
   AND e1.EmployeeID < e2.EmployeeID;

-- Q8. Find employees and managers who belong to the same department.
SELECT e.EmployeeName AS Employee, m.EmployeeName AS Manager,
       e.DepartmentID
FROM Employees e
INNER JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.DepartmentID = m.DepartmentID;

-- Q9. Find employees who earn less than their managers.
SELECT e.EmployeeName AS Employee, e.Salary AS EmployeeSalary,
       m.EmployeeName AS Manager, m.Salary AS ManagerSalary
FROM Employees e
INNER JOIN Employees m ON e.ManagerID = m.EmployeeID
WHERE e.Salary < m.Salary;

-- Q10. Display all employees and manager names when available.
SELECT e.EmployeeID, e.EmployeeName AS Employee,
       m.EmployeeName AS Manager
FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID;
