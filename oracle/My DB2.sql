-- Oracle SQL Tutorial: Displaying Data from Multiple Tables

-- ========================================
-- Sample Data Description
-- ========================================

-- Sample data for employees table:
-- | emp_id | emp_name | dept_id |
-- |--------|----------|---------|
-- | 101    | Alice    | 1       |
-- | 102    | Bob      | 2       |
-- | 103    | Carol    | 1       |

-- Sample data for departments table:
-- | dept_id | dept_name |
-- |---------|-----------|
-- | 1       | HR        |
-- | 2       | IT        |

-- Sample data for salaries table:
-- | emp_id | salary |
-- |--------|--------|
-- | 101    | 50000  |
-- | 102    | 60000  |


-- ========================================
-- INNER JOIN
-- Show employees with their department names.
-- ========================================
SELECT 
  e.emp_id,        -- employee ID
  e.emp_name,      -- employee name
  d.dept_name      -- department name
FROM 
  employees e
JOIN 
  departments d
ON 
  e.dept_id = d.dept_id;


-- ========================================
-- LEFT JOIN (LEFT OUTER JOIN)
-- Show all employees, even if they don't belong to any department.
-- ========================================
SELECT 
  e.emp_id,
  e.emp_name,
  d.dept_name
FROM 
  employees e
LEFT JOIN 
  departments d
ON 
  e.dept_id = d.dept_id;
-- dept_name will be NULL if no match


-- ========================================
-- RIGHT JOIN (RIGHT OUTER JOIN)
-- Show all departments, even those with no employees.
-- ========================================
SELECT 
  e.emp_id,
  e.emp_name,
  d.dept_name
FROM 
  employees e
RIGHT JOIN 
  departments d
ON 
  e.dept_id = d.dept_id;
-- emp_id and emp_name will be NULL if no employee in department


-- ========================================
-- FULL OUTER JOIN
-- Show all data from both employees and departments.
-- ========================================
SELECT 
  e.emp_id,
  e.emp_name,
  d.dept_name
FROM 
  employees e
FULL OUTER JOIN 
  departments d
ON 
  e.dept_id = d.dept_id;
-- NULLs will appear where no match exists


-- ========================================
-- JOINING MORE THAN TWO TABLES
-- Join employees, departments, and salaries
-- ========================================
SELECT 
  e.emp_id,           -- employee ID
  e.emp_name,         -- employee name
  d.dept_name,        -- department name
  s.salary            -- salary from salaries table
FROM 
  employees e
JOIN 
  departments d ON e.dept_id = d.dept_id
JOIN 
  salaries s ON e.emp_id = s.emp_id;
-- Only matching records from all 3 tables


-- ========================================
-- DESCRIBE TABLE STRUCTURE
-- Use these commands to view table columns
-- ========================================
DESC employees;
DESC departments;
DESC salaries;

