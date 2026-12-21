
-- =====================================================
-- PROJECT: HR & Workforce Analytics
-- FILE: 01_database_exploration.sql
-- PURPOSE: Initial exploration of the Employees database
-- DATABASE: employees
-- =====================================================


-- 1. Select the database
USE employees;


-- 2. Check available tables
SHOW TABLES;


-- 3. Count records in all tables
SELECT
    'employees' AS table_name,
    COUNT(*) AS total_rows
FROM employees

UNION ALL

SELECT
    'departments',
    COUNT(*)
FROM departments

UNION ALL

SELECT
    'dept_emp',
    COUNT(*)
FROM dept_emp

UNION ALL

SELECT
    'dept_mng',
    COUNT(*)
FROM dept_mng

UNION ALL

SELECT
    'salaries',
    COUNT(*)
FROM salaries

UNION ALL

SELECT
    'titles',
    COUNT(*)
FROM titles;


-- 4. Inspect table structures

DESCRIBE employees;

DESCRIBE departments;

DESCRIBE dept_emp;

DESCRIBE dept_mng;

DESCRIBE salaries;

DESCRIBE titles;


-- =====================================================
-- INITIAL DATABASE AUDIT
-- Observed results: 21 December 2026
--
-- employees:   100,024 rows
-- departments: 9 rows
-- dept_emp:    110,545 rows
-- dept_mng:    24 rows
-- salaries:    950,571 rows
-- titles:      148,189 rows
--
-- Total records across all tables: 1,309,362
-- Number of tables: 6
-- =====================================================
