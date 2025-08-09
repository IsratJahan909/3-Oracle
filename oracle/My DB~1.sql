
-- 1. Select All Columns
SELECT * FROM employees;

-- 2. Select Specific Columns
SELECT first_name, email FROM employees;

-- 3. Use WHERE to Filter Rows
SELECT * FROM employees WHERE employee_id = 1;
SELECT * FROM employees WHERE employee_id != 1;
SELECT * FROM employees WHERE employee_id <> 1;
SELECT * FROM employees WHERE employee_id not in (5,3,2,7);
SELECT * FROM employees WHERE manager_id is null;

SELECT * FROM employees WHERE first_name like '%a';
SELECT * FROM employees WHERE first_name like 'S%';
SELECT * FROM employees WHERE first_name like '%ma%';
SELECT * FROM employees WHERE first_name like '_a%';



SELECT * FROM products WHERE list_price > 2000;

SELECT product_name, standard_cost  FROM products 
       WHERE list_price > 2000 and list_price <3000;


-- 4. Sorting Results - ORDER BY
SELECT * FROM employees ORDER BY age;
SELECT * FROM employees ORDER BY age DESC;

-- 5. Using Aliases - AS
SELECT name AS student_name, grade AS student_grade FROM employees;

-- 6. Limit the Number of Results - LIMIT (MySQL/PostgreSQL)
--SELECT * FROM employees LIMIT 5;
SELECT * FROM employees FETCH FIRST 5 ROWS ONLY;

SELECT * FROM employees 
OFFSET 5 ROWS
FETCH NEXT 2 ROWS ONLY;


-- 6. Limit the Number of Results - Oracle
SELECT * FROM employees WHERE ROWNUM <= 3;

-- 7. Select Unique Values - DISTINCT
SELECT DISTINCT grade FROM employees;

-- Practice Challenges

-- a. Getting all male employees older than 20
SELECT * FROM employees WHERE gender = 'M' AND age > 20;

-- b. Showing only names and grades of female employees
SELECT name, grade FROM employees WHERE gender = 'F';

-- c. Sorting employees by name in descending order
SELECT * FROM employees ORDER BY name DESC;
SELECT * FROM employees ORDER BY manager_id DESC, first_name ;

