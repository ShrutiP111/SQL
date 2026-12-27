-- SQL Day 26: Stored Procedures - 10 Questions and Answers
-- Database style: MySQL
-- Sample table used:
-- Employees(EmployeeID, EmployeeName, DepartmentID, Salary)

-- Q1. What is a Stored Procedure?
-- Answer: A Stored Procedure is a named collection of SQL statements
-- stored in the database and executed when called.

-- Q2. Create a simple Stored Procedure to display all employees.
DELIMITER //
CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employees;
END //
DELIMITER ;

-- Q3. How do you execute a Stored Procedure?
CALL GetAllEmployees();

-- Q4. Create a Stored Procedure with an IN parameter.
DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(IN deptId INT)
BEGIN
    SELECT *
    FROM Employees
    WHERE DepartmentID = deptId;
END //
DELIMITER ;

-- Execute the procedure with department ID 2.
CALL GetEmployeesByDepartment(2);

-- Q5. Create a Stored Procedure with an IN parameter to find employees
-- whose salary is greater than a given amount.
DELIMITER //
CREATE PROCEDURE GetEmployeesByMinimumSalary(IN minSalary DECIMAL(10,2))
BEGIN
    SELECT EmployeeID, EmployeeName, Salary
    FROM Employees
    WHERE Salary > minSalary;
END //
DELIMITER ;

CALL GetEmployeesByMinimumSalary(30000);

-- Q6. Create a Stored Procedure with an OUT parameter to return
-- the total number of employees.
DELIMITER //
CREATE PROCEDURE GetEmployeeCount(OUT totalEmployees INT)
BEGIN
    SELECT COUNT(*) INTO totalEmployees
    FROM Employees;
END //
DELIMITER ;

CALL GetEmployeeCount(@total);
SELECT @total AS TotalEmployees;

-- Q7. Create a Stored Procedure with an INOUT parameter.
-- It increases the supplied value by 10.
DELIMITER //
CREATE PROCEDURE IncreaseValue(INOUT inputValue INT)
BEGIN
    SET inputValue = inputValue + 10;
END //
DELIMITER ;

SET @number = 20;
CALL IncreaseValue(@number);
SELECT @number AS UpdatedValue;

-- Q8. How can you see the definition of a Stored Procedure?
SHOW CREATE PROCEDURE GetAllEmployees;

-- Q9. How can you remove a Stored Procedure?
DROP PROCEDURE IF EXISTS GetAllEmployees;

-- Q10. What is the difference between IN, OUT, and INOUT parameters?
-- Answer:
-- IN: Sends a value into the procedure. It is the default parameter mode.
-- OUT: Returns a value from the procedure to the caller.
-- INOUT: Sends a value into the procedure and returns its modified value.

-- Extra practice:
-- Create and call a procedure that displays employees in a salary range.
DELIMITER //
CREATE PROCEDURE GetEmployeesBySalaryRange(
    IN minSalary DECIMAL(10,2),
    IN maxSalary DECIMAL(10,2)
)
BEGIN
    SELECT EmployeeID, EmployeeName, Salary
    FROM Employees
    WHERE Salary BETWEEN minSalary AND maxSalary;
END //
DELIMITER ;

CALL GetEmployeesBySalaryRange(20000, 50000);

-- Note: Run each CREATE PROCEDURE statement once.
-- The Employees table must exist before running these examples.
