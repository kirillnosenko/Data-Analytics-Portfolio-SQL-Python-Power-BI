
-- =====================================================
-- PROJECT: HR & Workforce Analytics
-- FILE: 02_data_quality_checks.sql
-- PURPOSE: Data quality assessment
-- DATABASE: employees
-- =====================================================

USE employees;


-- =====================================================
-- 1. CHECK MISSING VALUES
-- =====================================================

-- Employees table
SELECT
    'employees' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(birth_date IS NULL) AS missing_birth_date,
    SUM(first_name IS NULL) AS missing_first_name,
    SUM(last_name IS NULL) AS missing_last_name,
    SUM(gender IS NULL) AS missing_gender,
    SUM(hire_date IS NULL) AS missing_hire_date
FROM employees;


-- Departments table
SELECT
    'departments' AS table_name,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(dept_name IS NULL) AS missing_dept_name
FROM departments;


-- Salaries table
SELECT
    'salaries' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(salary IS NULL) AS missing_salary,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM salaries;


-- Titles table
SELECT
    'titles' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(title IS NULL) AS missing_title,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM titles;


-- Department assignment table
SELECT
    'dept_emp' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM dept_emp;


-- Department managers table
SELECT
    'dept_mng' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM dept_mng;

-- =====================================================
-- 2. CHECK DUPLICATE PRIMARY KEYS
-- =====================================================

-- Employees
SELECT
    'employees' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT emp_no
    FROM employees
    GROUP BY emp_no
    HAVING COUNT(*) > 1
) AS duplicates_employees;


-- Departments
SELECT
    'departments' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT dept_no
    FROM departments
    GROUP BY dept_no
    HAVING COUNT(*) > 1
) AS duplicates_departments;


-- Department assignments
SELECT
    'dept_emp' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT emp_no, dept_no, from_date
    FROM dept_emp
    GROUP BY emp_no, dept_no, from_date
    HAVING COUNT(*) > 1
) AS duplicates_dept_emp;


-- Department managers
SELECT
    'dept_mng' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT emp_no, dept_no, from_date
    FROM dept_mng
    GROUP BY emp_no, dept_no, from_date
    HAVING COUNT(*) > 1
) AS duplicates_dept_mng;


-- Salaries
SELECT
    'salaries' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT emp_no, from_date
    FROM salaries
    GROUP BY emp_no, from_date
    HAVING COUNT(*) > 1
) AS duplicates_salaries;


-- Titles
SELECT
    'titles' AS table_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT emp_no, from_date
    FROM titles
    GROUP BY emp_no, from_date
    HAVING COUNT(*) > 1
) AS duplicates_titles;

-- =====================================================
-- 3. CHECK DATE LOGIC
-- =====================================================

-- 3.1 Employee birth date must be earlier than hire date

SELECT
    COUNT(*) AS invalid_employee_dates
FROM employees
WHERE birth_date >= hire_date;


-- 3.2 Department assignment date validation

SELECT
    COUNT(*) AS invalid_dept_emp_dates
FROM dept_emp
WHERE from_date > to_date;


-- 3.3 Department manager date validation

SELECT
    COUNT(*) AS invalid_dept_mng_dates
FROM dept_mng
WHERE from_date > to_date;


-- 3.4 Salary history date validation

SELECT
    COUNT(*) AS invalid_salary_dates
FROM salaries
WHERE from_date > to_date;


-- 3.5 Job title history date validation

SELECT
    COUNT(*) AS invalid_title_dates
FROM titles
WHERE from_date > to_date;

-- =====================================================
-- 4. CHECK REFERENTIAL INTEGRITY
-- =====================================================

-- 4.1 Department assignments: missing employees

SELECT
    COUNT(*) AS orphan_employee_assignments
FROM dept_emp de
LEFT JOIN employees e
    ON de.emp_no = e.emp_no
WHERE e.emp_no IS NULL;


-- 4.2 Department assignments: missing departments

SELECT
    COUNT(*) AS orphan_department_assignments
FROM dept_emp de
LEFT JOIN departments d
    ON de.dept_no = d.dept_no
WHERE d.dept_no IS NULL;


-- 4.3 Department managers: missing employees

SELECT
    COUNT(*) AS orphan_employee_managers
FROM dept_mng dm
LEFT JOIN employees e
    ON dm.emp_no = e.emp_no
WHERE e.emp_no IS NULL;


-- 4.4 Department managers: missing departments

SELECT
    COUNT(*) AS orphan_department_managers
FROM dept_mng dm
LEFT JOIN departments d
    ON dm.dept_no = d.dept_no
WHERE d.dept_no IS NULL;


-- 4.5 Salaries: missing employees

SELECT
    COUNT(*) AS orphan_salary_records
FROM salaries s
LEFT JOIN employees e
    ON s.emp_no = e.emp_no
WHERE e.emp_no IS NULL;


-- 4.6 Titles: missing employees

SELECT
    COUNT(*) AS orphan_title_records
FROM titles t
LEFT JOIN employees e
    ON t.emp_no = e.emp_no
WHERE e.emp_no IS NULL;

-- =====================================================
-- DATA QUALITY AUDIT SUMMARY
-- Observed results: 21 December 2026
--
-- 1. Missing values:
--    No NULL values found in checked columns.
--
-- 2. Duplicate primary keys:
--    No duplicate key groups found.
--
-- 3. Date logic:
--    No invalid date sequences found.
--
-- 4. Referential integrity:
--    No orphan records found in checked relationships.
--
-- CONCLUSION:
-- All executed data quality checks passed.
--
-- Note:
-- These checks do not represent an exhaustive
-- validation of all possible data quality issues.
-- =====================================================

