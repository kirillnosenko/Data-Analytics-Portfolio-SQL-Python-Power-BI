
-- HR & Workforce Analytics
-- Employee analysis

USE employees;


-- Total employees
SELECT
    COUNT(*) AS total_employees
FROM employees;

-- Current Employees
-- Count employees with an active department assignment

SELECT
    COUNT(DISTINCT emp_no) AS current_employees
FROM dept_emp
WHERE to_date = '9999-01-01';


-- Employees by gender
SELECT
    gender,
    COUNT(*) AS employee_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees),
        2
    ) AS percentage
FROM employees
GROUP BY gender
ORDER BY employee_count DESC;


-- New hires by year
SELECT
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS employees_hired
FROM employees
GROUP BY YEAR(hire_date)
ORDER BY hire_year;


-- Current employees by department
SELECT
    d.dept_name,
    COUNT(DISTINCT de.emp_no) AS employee_count
FROM departments d
LEFT JOIN dept_emp de
    ON d.dept_no = de.dept_no
    AND de.to_date = '9999-01-01'
GROUP BY d.dept_no, d.dept_name
ORDER BY employee_count DESC;


-- Current employees by gender
SELECT
    e.gender,
    COUNT(DISTINCT e.emp_no) AS employee_count,
    ROUND(
        COUNT(DISTINCT e.emp_no) * 100.0 /
        (
            SELECT COUNT(DISTINCT emp_no)
            FROM dept_emp
            WHERE to_date = '9999-01-01'
        ),
        2
    ) AS percentage
FROM employees e
JOIN dept_emp de
    ON e.emp_no = de.emp_no
WHERE de.to_date = '9999-01-01'
GROUP BY e.gender
ORDER BY employee_count DESC;

-- Check the date range of employee records
SELECT
    MIN(hire_date) AS first_hire_date,
    MAX(hire_date) AS last_hire_date,
    COUNT(*) AS total_employees
FROM employees;

-- Employee age distribution
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 20 AND 24 THEN '20-24'
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 25 AND 29 THEN '25-29'
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 30 AND 34 THEN '30-34'
        ELSE 'Other'
    END AS age_group,
    COUNT(*) AS employee_count
FROM employees
GROUP BY age_group
ORDER BY age_group;

-- Employee departures by year
SELECT
    YEAR(to_date) AS departure_year,
    COUNT(DISTINCT emp_no) AS employees_left
FROM dept_emp
WHERE to_date < '9999-01-01'
GROUP BY YEAR(to_date)
ORDER BY departure_year;

-- Employees whose last department assignment has ended
SELECT
    YEAR(last_date) AS departure_year,
    COUNT(*) AS employees_left
FROM (
    SELECT
        emp_no,
        MAX(to_date) AS last_date
    FROM dept_emp
    GROUP BY emp_no
) AS employee_last_date
WHERE last_date < '9999-01-01'
GROUP BY YEAR(last_date)
ORDER BY departure_year;

-- Average employee tenure before leaving
SELECT
    ROUND(AVG(TIMESTAMPDIFF(YEAR, e.hire_date, x.last_date)), 1)
        AS avg_tenure_years,
    MIN(TIMESTAMPDIFF(YEAR, e.hire_date, x.last_date))
        AS min_tenure_years,
    MAX(TIMESTAMPDIFF(YEAR, e.hire_date, x.last_date))
        AS max_tenure_years,
    COUNT(*) AS employees_left
FROM (
    SELECT
        emp_no,
        MAX(to_date) AS last_date
    FROM dept_emp
    GROUP BY emp_no
) x
JOIN employees e
    ON e.emp_no = x.emp_no
WHERE x.last_date < '9999-01-01';

-- Employee departures by tenure group
SELECT
    CASE
        WHEN tenure_years < 1 THEN 'Less than 1 year'
        WHEN tenure_years < 3 THEN '1-2 years'
        WHEN tenure_years < 5 THEN '3-4 years'
        WHEN tenure_years < 10 THEN '5-9 years'
        ELSE '10+ years'
    END AS tenure_group,
    COUNT(*) AS employees_left
FROM (
    SELECT
        TIMESTAMPDIFF(
            YEAR,
            e.hire_date,
            x.last_date
        ) AS tenure_years
    FROM (
        SELECT
            emp_no,
            MAX(to_date) AS last_date
        FROM dept_emp
        GROUP BY emp_no
    ) x
    JOIN employees e
        ON e.emp_no = x.emp_no
    WHERE x.last_date < '9999-01-01'
) AS tenure_data
GROUP BY tenure_group
ORDER BY MIN(tenure_years);

-- Departure count by last recorded department
SELECT
    d.dept_name,
    COUNT(*) AS employees_left
FROM (
    SELECT
        emp_no,
        dept_no,
        to_date,
        ROW_NUMBER() OVER (
            PARTITION BY emp_no
            ORDER BY to_date DESC, from_date DESC
        ) AS rn
    FROM dept_emp
) AS last_assignment
JOIN departments d
    ON d.dept_no = last_assignment.dept_no
WHERE rn = 1
  AND to_date < '9999-01-01'
GROUP BY d.dept_name
ORDER BY employees_left DESC;

-- departure analysis in percentage 
SELECT
    d.dept_name,
    COUNT(DISTINCT de.emp_no) AS total_employees,
    COUNT(DISTINCT CASE
        WHEN last_assignment.last_date < '9999-01-01'
        THEN de.emp_no
    END) AS employees_left,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN last_assignment.last_date < '9999-01-01'
            THEN de.emp_no
        END) * 100.0
        / COUNT(DISTINCT de.emp_no),
        2
    ) AS departure_percentage
FROM departments d
JOIN dept_emp de
    ON d.dept_no = de.dept_no
JOIN (
    SELECT
        emp_no,
        MAX(to_date) AS last_date
    FROM dept_emp
    GROUP BY emp_no
) last_assignment
    ON de.emp_no = last_assignment.emp_no
GROUP BY d.dept_no, d.dept_name
ORDER BY departure_percentage DESC;

-- Average salary by department
SELECT
    d.dept_name,
    COUNT(DISTINCT e.emp_no) AS employee_count,
    ROUND(AVG(s.salary), 2) AS avg_salary,
    MIN(s.salary) AS min_salary,
    MAX(s.salary) AS max_salary
FROM employees e
JOIN dept_emp de
    ON e.emp_no = de.emp_no
JOIN departments d
    ON de.dept_no = d.dept_no
JOIN salaries s
    ON e.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
GROUP BY d.dept_name
ORDER BY avg_salary DESC;

-- Average salary by gender and department
SELECT
    d.dept_name,
    e.gender,
    COUNT(DISTINCT e.emp_no) AS employee_count,
    ROUND(AVG(s.salary), 2) AS avg_salary
FROM employees e
JOIN dept_emp de
    ON e.emp_no = de.emp_no
JOIN departments d
    ON de.dept_no = d.dept_no
JOIN salaries s
    ON e.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
GROUP BY
    d.dept_name,
    e.gender
ORDER BY
    d.dept_name,
    e.gender;
    
-- Salary difference by department
    SELECT
    d.dept_name,

    ROUND(AVG(CASE
        WHEN e.gender = 'M' THEN s.salary
    END), 2) AS male_salary,

    ROUND(AVG(CASE
        WHEN e.gender = 'F' THEN s.salary
    END), 2) AS female_salary,

    ROUND(
        AVG(CASE WHEN e.gender = 'M' THEN s.salary END)
        -
        AVG(CASE WHEN e.gender = 'F' THEN s.salary END),
        2
    ) AS salary_difference,

    ROUND(
        (
            AVG(CASE WHEN e.gender = 'M' THEN s.salary END)
            -
            AVG(CASE WHEN e.gender = 'F' THEN s.salary END)
        )
        / AVG(CASE WHEN e.gender = 'F' THEN s.salary END) * 100,
        2
    ) AS difference_percent

FROM employees e
JOIN dept_emp de
    ON e.emp_no = de.emp_no
JOIN departments d
    ON de.dept_no = d.dept_no
JOIN salaries s
    ON e.emp_no = s.emp_no

WHERE de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'

GROUP BY d.dept_name
ORDER BY difference_percent DESC;
