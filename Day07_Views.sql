

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

INSERT INTO employees VALUES
(101, 'Amit', 45000, 1),
(102, 'Sneha', 55000, 1),
(103, 'Rahul', 35000, 2),
(104, 'Priya', 60000, 3),
(105, 'Neha', 40000, 2);

/*
---------------------------------------------------------
2. CREATE A SIMPLE VIEW
---------------------------------------------------------
Syntax:
CREATE VIEW view_name AS
SELECT columns FROM table_name;
*/

CREATE VIEW employee_view AS
SELECT employee_id, employee_name, salary
FROM employees;

SELECT * FROM employee_view;

/*
---------------------------------------------------------
3. CREATE A VIEW WITH WHERE CONDITION
---------------------------------------------------------
*/

CREATE VIEW high_salary_employees AS
SELECT employee_id, employee_name, salary
FROM employees
WHERE salary > 40000;

SELECT * FROM high_salary_employees;

/*
---------------------------------------------------------
4. CREATE A VIEW USING JOIN
---------------------------------------------------------
*/

CREATE VIEW employee_department_view AS
SELECT
    e.employee_id,
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;

SELECT * FROM employee_department_view;

/*
---------------------------------------------------------
5. USE WHERE AND ORDER BY WITH A VIEW
---------------------------------------------------------
*/

SELECT *
FROM employee_view
WHERE salary >= 45000;

SELECT *
FROM employee_view
ORDER BY salary DESC;

/*
---------------------------------------------------------
6. CREATE OR REPLACE VIEW
---------------------------------------------------------
Creates a view or replaces its existing definition.
*/

CREATE OR REPLACE VIEW employee_view AS
SELECT employee_id, employee_name, salary, department_id
FROM employees;

SELECT * FROM employee_view;

/*
---------------------------------------------------------
7. ALTER VIEW
---------------------------------------------------------
Changes the query definition of an existing view.
*/

ALTER VIEW employee_view AS
SELECT employee_id, employee_name
FROM employees;

SELECT * FROM employee_view;

/*
---------------------------------------------------------
8. DROP VIEW
---------------------------------------------------------
Removes the view, not the original table or its records.
*/

-- Run this only when you no longer need this view:
-- DROP VIEW employee_view;

/*
---------------------------------------------------------
9. CHECK VIEW DEFINITION
---------------------------------------------------------
*/

SHOW CREATE VIEW employee_department_view;


