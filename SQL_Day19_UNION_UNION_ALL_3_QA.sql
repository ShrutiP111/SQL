-- Sample tables:
-- Employees(EmployeeID, EmployeeName, Department, Salary, City)
-- FormerEmployees(EmployeeID, EmployeeName, Department, Salary, City)

-- Question 1:
-- Display a combined list of current and former employee names.
-- UNION removes duplicate rows.
SELECT EmployeeName
FROM Employees
UNION
SELECT EmployeeName
FROM FormerEmployees;


-- Question 2:
-- Display all employee names from both tables, including duplicates.
-- UNION ALL keeps duplicate rows.
SELECT EmployeeName
FROM Employees
UNION ALL
SELECT EmployeeName
FROM FormerEmployees;


-- Question 3:
-- Display employee names and departments from both tables,
-- and sort the combined result by employee name.
SELECT EmployeeName, Department
FROM Employees
UNION
SELECT EmployeeName, Department
FROM FormerEmployees
ORDER BY EmployeeName ASC;
