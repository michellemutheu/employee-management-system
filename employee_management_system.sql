-- ================================
-- EMPLOYEE MANAGEMENT SYSTEM
-- SQL MINI PROJECT
-- ================================

-- 🧱 STEP 1: CREATE TABLE
CREATE TABLE employees (
    employee_id INT,
    full_name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10, 2),
    hire_date DATE
);

-- 🧪 STEP 2: INSERT DATA
INSERT INTO employees (employee_id, full_name, department, salary, hire_date)
VALUES (1, 'Michelle Mutheu', 'IT', 350000.00, '2026-05-13');

INSERT INTO employees (employee_id, full_name, department, salary, hire_date)
VALUES (2, 'Faith Koki', 'IT', 300000.00, '2024-01-13');

INSERT INTO employees (employee_id, full_name, department, salary, hire_date)
VALUES (3, 'Joseph Mutuku', 'EDUCATION', 150000.00, '2026-01-01');

INSERT INTO employees (employee_id, full_name, department, salary, hire_date)
VALUES (4, 'David Maluki', 'EDUCATION', 70000.00, '2016-01-13');


-- 📊 STEP 3: BASIC QUERIES

-- Show all employees
SELECT * FROM employees;

-- Show only IT employees
SELECT * FROM employees
WHERE department = 'IT';

-- Show employees sorted by salary (highest to lowest)
SELECT * FROM employees
ORDER BY salary DESC;


-- 📈 STEP 4: ANALYTICS QUERIES

-- Average salary of all employees
SELECT AVG(salary) AS average_salary
FROM employees;

-- Average salary per department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Departments with more than 1 employee
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;


-- 📋 STEP 5: FINAL CLEAN REPORT

SELECT full_name, department, salary
FROM employees
ORDER BY salary DESC;