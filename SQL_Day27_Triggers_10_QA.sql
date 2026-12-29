-- SQL Day 27: Triggers - 10 Questions and Answers
-- Database: MySQL
-- Required table: Employees(EmployeeID, EmployeeName, DepartmentID, Salary)

-- Create an audit table for trigger examples.
CREATE TABLE IF NOT EXISTS EmployeeAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    ActionType VARCHAR(20),
    ActionTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Q1. What is a Trigger?
-- Answer: A Trigger is a database object that automatically executes
-- when an INSERT, UPDATE, or DELETE event occurs on a table.

-- Q2. Create a BEFORE INSERT trigger to prevent negative salaries.
DELIMITER //
CREATE TRIGGER BeforeEmployeeInsert
BEFORE INSERT ON Employees
FOR EACH ROW
BEGIN
    IF NEW.Salary < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //
DELIMITER ;

-- Q3. What are NEW and OLD in triggers?
-- Answer: NEW refers to the new row values in INSERT and UPDATE triggers.
-- OLD refers to existing row values in UPDATE and DELETE triggers.
-- NEW is not available in DELETE triggers; OLD is not available in INSERT triggers.

-- Q4. Create an AFTER INSERT trigger to record new employees.
DELIMITER //
CREATE TRIGGER AfterEmployeeInsert
AFTER INSERT ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO EmployeeAudit (EmployeeID, ActionType)
    VALUES (NEW.EmployeeID, 'INSERT');
END //
DELIMITER ;

-- Q5. Insert a sample employee to test the trigger.
-- Make sure EmployeeID is not already used and DepartmentID is valid.
-- INSERT INTO Employees (EmployeeID, EmployeeName, DepartmentID, Salary)
-- VALUES (101, 'Amit', 1, 35000);

-- Q6. Create an AFTER UPDATE trigger to record salary changes.
DELIMITER //
CREATE TRIGGER AfterEmployeeUpdate
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    IF OLD.Salary <> NEW.Salary THEN
        INSERT INTO EmployeeAudit (EmployeeID, ActionType)
        VALUES (NEW.EmployeeID, 'UPDATE');
    END IF;
END //
DELIMITER ;

-- Q7. Create an AFTER DELETE trigger to record deleted employees.
DELIMITER //
CREATE TRIGGER AfterEmployeeDelete
AFTER DELETE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO EmployeeAudit (EmployeeID, ActionType)
    VALUES (OLD.EmployeeID, 'DELETE');
END //
DELIMITER ;

-- Q8. Display all audit records.
SELECT *
FROM EmployeeAudit
ORDER BY ActionTime;

-- Q9. How can you list triggers in the current database?
SHOW TRIGGERS;

-- Q10. How can you remove a trigger?
DROP TRIGGER IF EXISTS BeforeEmployeeInsert;

-- Extra practice: Count the recorded actions by type.
SELECT ActionType, COUNT(*) AS TotalActions
FROM EmployeeAudit
GROUP BY ActionType;

-- Notes:
-- Run each CREATE TRIGGER statement only once.
-- The Employees table must exist before creating these triggers.
-- Triggers execute automatically; they are not run using CALL.
-- MySQL triggers are row-level and use FOR EACH ROW.
