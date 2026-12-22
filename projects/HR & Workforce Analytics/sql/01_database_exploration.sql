-- Select database
USE employees;


-- Available tables
SHOW TABLES;


-- Row counts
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


-- Table structure

DESCRIBE employees;

DESCRIBE departments;

DESCRIBE dept_emp;

DESCRIBE dept_mng;

DESCRIBE salaries;

DESCRIBE titles;
