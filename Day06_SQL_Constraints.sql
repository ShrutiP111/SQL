-- SQL DAILY PRACTICE - DAY 06
-- Topic: SQL Constraints | Database: MySQL
-- File: Day06_SQL_Constraints.sql

CREATE DATABASE IF NOT EXISTS SQL_Daily_Practice;
USE SQL_Daily_Practice;

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

-- 1. PRIMARY KEY and NOT NULL
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. PRIMARY KEY, UNIQUE, DEFAULT, CHECK and FOREIGN KEY
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 25000,
    age INT CHECK (age >= 18),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

-- 3. Insert valid sample data
INSERT INTO Departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance');

INSERT INTO Employees
(employee_id, employee_name, email, salary, age, department_id)
VALUES
(101, 'Amit', 'amit@example.com', 45000, 25, 1),
(102, 'Priya', 'priya@example.com', 55000, 27, 1),
(103, 'Rahul', 'rahul@example.com', 35000, 23, 2),
(104, 'Sneha', 'sneha@example.com', 60000, 29, 3);

SELECT * FROM Departments;
SELECT * FROM Employees;

-- 4. DEFAULT: salary gets 25000 when omitted
INSERT INTO Employees
(employee_id, employee_name, email, age, department_id)
VALUES
(105, 'Neha', 'neha@example.com', 24, 2);

SELECT * FROM Employees WHERE employee_id = 105;

-- 5. Add a CHECK constraint using ALTER TABLE
ALTER TABLE Employees
ADD CONSTRAINT chk_salary_positive CHECK (salary > 0);

-- 6. Add a column with a DEFAULT value
ALTER TABLE Employees
ADD COLUMN city VARCHAR(50) DEFAULT 'Pune';

SELECT * FROM Employees;

-- 7. Drop the CHECK constraint
ALTER TABLE Employees
DROP CHECK chk_salary_positive;

-- 8. Drop a column
ALTER TABLE Employees
DROP COLUMN city;

-- 9. Constraint violation examples
-- Uncomment and run ONE statement at a time to see the error.

-- Duplicate PRIMARY KEY: should fail
-- INSERT INTO Employees (employee_id, employee_name)
-- VALUES (101, 'Duplicate ID');

-- Duplicate UNIQUE email: should fail
-- INSERT INTO Employees (employee_id, employee_name, email)
-- VALUES (106, 'Test User', 'amit@example.com');

-- NULL in NOT NULL column: should fail
-- INSERT INTO Employees (employee_id, employee_name)
-- VALUES (107, NULL);

-- Age below 18 violates CHECK (MySQL 8.0.16+)
-- INSERT INTO Employees (employee_id, employee_name, age)
-- VALUES (108, 'Young User', 16);

-- Unknown department violates FOREIGN KEY
-- INSERT INTO Employees (employee_id, employee_name, department_id)
-- VALUES (109, 'Unknown Department User', 99);

-- =========================================================
-- PRACTICE QUESTIONS - TRY YOURSELF
-- =========================================================

-- Q1. Create a Students table with student_id as PRIMARY KEY
--     and student_name as NOT NULL.
-- Q2. Add a UNIQUE constraint on the student's email column.
-- Q3. Create a Courses table with course_id as PRIMARY KEY
--     and course_name as UNIQUE.
-- Q4. Add a CHECK constraint to ensure marks are between 0 and 100.
-- Q5. Add a DEFAULT value of 'Nagpur' to a student city column.
-- Q6. Create an Orders table with order_id as PRIMARY KEY
--     and customer_id as a FOREIGN KEY referencing Customers.
-- Q7. Use ALTER TABLE to add a phone_number column.
-- Q8. Drop a constraint from a table.

-- =========================================================
-- QUICK REVISION
-- =========================================================
-- PRIMARY KEY : Uniquely identifies each row; cannot be NULL.
-- FOREIGN KEY : Links a column to a key in another table.
-- UNIQUE      : Prevents duplicate values.
-- NOT NULL    : Prevents NULL values.
-- CHECK       : Allows values only when a condition is true.
-- DEFAULT     : Supplies a value when no value is provided.
-- ALTER TABLE : Changes the structure of an existing table.
--
-- Note: MySQL enforces CHECK constraints in version 8.0.16+
-- and later. Syntax may differ across database systems.

-- END OF DAY 06
