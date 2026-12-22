USE employees;

-- Missing values

-- Employees
SELECT
    'employees' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(birth_date IS NULL) AS missing_birth_date,
    SUM(first_name IS NULL) AS missing_first_name,
    SUM(last_name IS NULL) AS missing_last_name,
    SUM(gender IS NULL) AS missing_gender,
    SUM(hire_date IS NULL) AS missing_hire_date
FROM employees;

-- Departments
SELECT
    'departments' AS table_name,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(dept_name IS NULL) AS missing_dept_name
FROM departments;

-- Salaries
SELECT
    'salaries' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(salary IS NULL) AS missing_salary,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM salaries;

-- Titles
SELECT
    'titles' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(title IS NULL) AS missing_title,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM titles;

-- Department assignments
SELECT
    'dept_emp' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM dept_emp;

-- Department managers
SELECT
    'dept_mng' AS table_name,
    SUM(emp_no IS NULL) AS missing_emp_no,
    SUM(dept_no IS NULL) AS missing_dept_no,
    SUM(from_date IS NULL) AS missing_from_date,
    SUM(to_date IS NULL) AS missing_to_date
FROM dept_mng;

-- Duplicate key checks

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

-- Date checks

-- Birth date before hire date

SELECT
    COUNT(*) AS invalid_employee_dates
FROM employees
WHERE birth_date >= hire_date;

-- Department assignment dates

SELECT
    COUNT(*) AS invalid_dept_emp_dates
FROM dept_emp
WHERE from_date > to_date;

-- Department manager dates

SELECT
    COUNT(*) AS invalid_dept_mng_dates
FROM dept_mng
WHERE from_date > to_date;

-- Salary dates

SELECT
    COUNT(*) AS invalid_salary_dates
FROM salaries
WHERE from_date > to_date;

-- Title dates

SELECT
    COUNT(*) AS invalid_title_dates
FROM titles
WHERE from_date > to_date;

-- Referential integrity

-- Assignments with no matching employee

SELECT
    COUNT(*) AS orphan_employee_assignments
FROM dept_emp de
LEFT JOIN employees e
    ON de.emp_no = e.emp_no
WHERE e.emp_no IS NULL;

-- Assignments with no matching department

SELECT
    COUNT(*) AS orphan_department_assignments
FROM dept_emp de
LEFT JOIN departments d
    ON de.dept_no = d.dept_no
WHERE d.dept_no IS NULL;

-- Managers with no matching employee

SELECT
    COUNT(*) AS orphan_employee_managers
FROM dept_mng dm
LEFT JOIN employees e
    ON dm.emp_no = e.emp_no
WHERE e.emp_no IS NULL;

-- Managers with no matching department

SELECT
    COUNT(*) AS orphan_department_managers
FROM dept_mng dm
LEFT JOIN departments d
    ON dm.dept_no = d.dept_no
WHERE d.dept_no IS NULL;

-- Salary records with no matching employee

SELECT
    COUNT(*) AS orphan_salary_records
FROM salaries s
LEFT JOIN employees e
    ON s.emp_no = e.emp_no
WHERE e.emp_no IS NULL;

-- Title records with no matching employee

SELECT
    COUNT(*) AS orphan_title_records
FROM titles t
LEFT JOIN employees e
    ON t.emp_no = e.emp_no
WHERE e.emp_no IS NULL;
