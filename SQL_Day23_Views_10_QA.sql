-- Sample tables used in these examples:
-- Employees(EmployeeID, EmployeeName, DepartmentID, Salary)
-- Departments(DepartmentID, DepartmentName)

-- Q1. What is a View in SQL?
-- Answer: A View is a virtual table based on the result of a SELECT query.
-- It usually stores the query definition, not a separate copy of the data.

-- Q2. Create a view to display employee names and salaries.
CREATE VIEW EmployeeSalaryView AS
SELECT EmployeeName, Salary
FROM Employees;

-- Q3. How can you retrieve data from a View?
SELECT *
FROM EmployeeSalaryView;

-- Q4. Create a view that displays employees earning more than 30000.
CREATE VIEW HighSalaryEmployees AS
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE Salary > 30000;

-- Q5. Display only employees earning more than 50000 from the view.
SELECT *
FROM HighSalaryEmployees
WHERE Salary > 50000;

-- Q6. Create a view using JOIN to show employee names and department names.
CREATE VIEW EmployeeDepartmentView AS
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- Q7. How do you change the definition of an existing View?
-- Answer: Use CREATE OR REPLACE VIEW in MySQL.
CREATE OR REPLACE VIEW EmployeeSalaryView AS
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE Salary >= 20000;

-- Q8. How can you remove a View?
DROP VIEW EmployeeSalaryView;

-- Q9. What is the difference between a Table and a View?
-- Answer:
-- Table: Stores data physically.
-- View: Presents data using a stored SELECT query.
-- A normal View reflects changes made to its underlying tables.

-- Q10. Can we insert or update data through a View?
-- Answer: Sometimes. Simple updatable Views may allow INSERT, UPDATE,
-- or DELETE. Views with GROUP BY, aggregate functions, DISTINCT,
-- or certain JOINs may not be updatable.

-- Extra practice:
-- Create a view that shows each department and the number of employees.
CREATE VIEW DepartmentEmployeeCount AS
SELECT d.DepartmentID, d.DepartmentName, COUNT(e.EmployeeID) AS TotalEmployees
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Display the department-wise employee count.
SELECT *
FROM DepartmentEmployeeCount;
