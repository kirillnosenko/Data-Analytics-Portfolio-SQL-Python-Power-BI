# Data Dictionary

## 1. Database Structure

The `employees` database contains six related tables. It combines employee and department information with historical records used to analyze workforce changes over time.

| Table | Description |
|---|---|
| `employees` | Employee master records |
| `departments` | Department reference data |
| `dept_emp` | Employee department assignment history |
| `dept_mng` | Department manager assignment history |
| `salaries` | Employee salary history |
| `titles` | Employee job title history |

## 2. Table Relationships

The database uses one-to-many relationships between employee and department records and their related historical tables.

| Parent Table | Related Table | Join Key |
|---|---|---|
| `employees` | `dept_emp` | `emp_no` |
| `departments` | `dept_emp` | `dept_no` |
| `employees` | `dept_mng` | `emp_no` |
| `departments` | `dept_mng` | `dept_no` |
| `employees` | `salaries` | `emp_no` |
| `employees` | `titles` | `emp_no` |

## 3. Data Structure and Keys

- `employees`: primary key — `emp_no`.
- `departments`: primary key — `dept_no`; `dept_name` is unique.
- `dept_emp`: composite primary key — (`emp_no`, `dept_no`, `from_date`).
- `dept_mng`: composite primary key — (`emp_no`, `from_date`, `dept_no`).
- `salaries`: composite primary key — (`emp_no`, `from_date`).
- `titles`: composite primary key — (`emp_no`, `from_date`).

Historical tables use foreign keys to reference the corresponding employee and department records.

## 4. Data Interpretation Rules

**Historical records**

The `dept_emp`, `dept_mng`, `salaries`, and `titles` tables store records over time. Multiple records for the same employee are expected and represent changes in department, management role, salary, or job title.

**Active records**

The value `9999-01-01` is used as a special end-date marker for active records in the dataset.

**Employee counting**

Use `COUNT(DISTINCT emp_no)` when counting employees across historical tables to avoid double-counting.

**Current department and salary**

For current workforce and salary analysis, use active records from both `dept_emp` and `salaries`, respectively.

**Historical analysis**

When analyzing past department assignments or salary changes, use the relevant date ranges rather than filtering only for active records.

---

*Source: MySQL `employees` database schema.*
