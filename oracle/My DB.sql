-- Sample Table: employees
-- Columns: emp_id, name, salary, department_id

-- 1. COUNT() - Count total number of rows
SELECT COUNT(*) AS total_rows FROM employees;

-- 2. COUNT(column) - Count non-NULL values
SELECT COUNT(salary) AS total_salaries FROM employees;
SELECT COUNT(manager_id) AS total_salaries FROM employees;

select last_name from employees where last_name like '%ph%' escape '\';

SELECT * 
FROM employees 
WHERE first_name LIKE 'R%e';




update employees set last_name = 'Stepshens' where employee_id = 105;

-- 3. COUNT() with GROUP BY - Count per department
SELECT department_id, COUNT(*) AS emp_count
FROM employees
GROUP BY department_id;

-- 4. SUM() - Total salary of all employees
SELECT SUM(salary) AS total_salary FROM employees;

-- 5. SUM() with GROUP BY - Total salary per department
SELECT department_id, SUM(salary) AS dept_salary
FROM employees
GROUP BY department_id;

-- 6. AVG() - Average salary of all employees (excluding NULLs)
SELECT AVG(salary) AS avg_salary FROM employees;

-- 7. MIN() - Lowest salary
SELECT MIN(salary) AS lowest_salary FROM employees;

-- 8. MAX() - Highest salary
SELECT MAX(salary) AS highest_salary FROM employees;

-- 9. STDDEV() - Standard deviation of salary values
SELECT STDDEV(salary) AS salary_stddev FROM employees;

-- 10. VARIANCE() - Statistical variance of salaries
SELECT VARIANCE(salary) AS salary_variance FROM employees;

-- 11. GROUPING() - Used with ROLLUP to identify subtotal/total rows
SELECT department_id, SUM(salary) AS total_salary, GROUPING(department_id) AS is_total
FROM employees
GROUP BY ROLLUP(department_id);

-- 12. GROUP BY with multiple aggregate functions
SELECT 
  department_id,
  COUNT(*) AS total_employees,
  SUM(salary) AS total_salary,
  AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;

-- 13. HAVING - Filtering groups by aggregate result
SELECT department_id, COUNT(*) AS emp_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;







-- Character Functions
-- Converts lowercase to uppercase
SELECT UPPER(first_name ||' '|| last_name) as name FROM employees;
SELECT UPPER(first_name ), UPPER(last_name) FROM employees; 

-- Converts uppercase to lowercase
SELECT LOWER(first_name ), LOWER(last_name) FROM employees; 

-- Capitalizes the first letter of each word
SELECT INITCAP(job_title) FROM employees; 
SELECT INITCAP('anc deh') FROM dual; 

-- Concatenates two strings
SELECT CONCAT(last_name, first_name) FROM employees; 
SELECT CONCAT(last_name, CONCAT(' ', job_title)) FROM employees; 

-- Extracts a substring starting from position 2 with length 3
SELECT SUBSTR(country_name, 1, 3) FROM countries;




SELECT country_name, UPPER(SUBSTR(country_name, 1, 3)) as cNAme FROM countries;
SELECT SUBSTR(UPPER(country_name), 1, 3) FROM countries;


-- Returns the length of a string
SELECT country_name, LENGTH(country_name) FROM countries; -- 6
-- Returns the position of the first occurrence of 'l'
SELECT country_name, INSTR(country_name, 'n') FROM countries; -- 3


SELECT country_name, INSTR(country_name, 'a', 1, 3) AS sp FROM countries 
         where country_name = 'Malaysia';


select * from products;

//INSTR(string, substring, start_position, occurrence);
SELECT INSTR('hello world', 'l', 1, 2) AS second_l_position FROM DUAL;

-- Replaces character 'j' with 'bl'
SELECT REPLACE(product_name, 'Xeon', 'ABC') FROM products;
SELECT REPLACE(REPLACE(product_name, 'V3', 'MMM'), 'Xeon', 'ABC') FROM products;

-- Removes leading and trailing spaces
SELECT TRIM(' A B ') FROM DUAL; -- 'A'



select * from  student;

select LENGTH(TRIM(first_name)) from  student where student_id = 1;


update student set first_name = ' Alice ABC ' where student_id = 1;
--SELECT lpad(product_name, 5) FROM products;
--
--SELECT RPAD(product_name, 5) FROM products;


select * from products;


ALTER TABLE products add LIST_PRICE_2 NUMBER(9,4);
update products set LIST_PRICE_2 = LIST_PRICE + 0.11122;



-- Number Functions
-- Rounds the number to 2 decimal places
SELECT list_price_2, ROUND(list_price_2, 2) as rounded FROM products; -- 123.46


-- Truncates the number to 2 decimal places
SELECT TRUNC(123, 2) FROM DUAL; -- 123.45
SELECT list_price_2, TRUNC(list_price_2, 5) as rounded FROM products; -- 123.46

-- Returns remainder of division
SELECT MOD(10, 3) FROM DUAL; -- 1
SELECT list_price_2, MOD(list_price_2, 5) FROM products; 

-- Rounds number up to next whole number
SELECT CEIL(4.1) FROM DUAL; -- 5
SELECT list_price_2, CEIL(list_price_2) FROM products; 

-- Rounds number down to previous whole number
SELECT FLOOR(4.7) FROM DUAL; -- 4
SELECT list_price_2, FLOOR(list_price_2) FROM products; 




-- Date Functions
-- Returns current system date and time
SELECT SYSDATE FROM DUAL;

SELECT list_price_2, FLOOR(list_price_2) as  flData, SYSDATE as today FROM products; 



-- Returns current date in session's time zone
SELECT CURRENT_DATE FROM DUAL;
-- Adds 2 months to current date
SELECT ADD_MONTHS(SYSDATE, 5) FROM DUAL;

-- Returns number of months between two dates
SELECT MONTHS_BETWEEN(
                  TO_DATE('2025-06-01','YYYY-MM-DD'), TO_DATE('2025-01-01','YYYY-MM-DD')
                          ) FROM DUAL; -- 5

select * from employees where manager_id > 'five';
select * from employees where hire_date > '07-JUN-16';
select * from employees where hire_date > TO_DATE('2016-06-01','YYYY-MM-DD');


-- Returns the date of next Friday
SELECT NEXT_DAY(SYSDATE, 'SATURDAY') FROM DUAL;
-- Returns the last date of current month
SELECT LAST_DAY(SYSDATE) FROM DUAL;
-- Rounds date to the beginning of the month
SELECT ROUND(SYSDATE, 'MONTH') FROM DUAL;
-- Truncates time portion from date
SELECT TRUNC(SYSDATE) FROM DUAL;

-- Conversion Functions
-- Converts date to string format
SELECT TO_CHAR(SYSDATE, 'DAY-DD-MON-YY') FROM DUAL; -- '12-MAY-2025'

select Last_name, TO_CHAR(hire_date, 'DAY') from employees where TO_CHAR(hire_date, 'DAY') = ' TUESDAY ';


SELECT last_name, first_name, TO_CHAR(hire_date, 'DAY') as Day FROM employees
WHERE TRIM(TO_CHAR(hire_date, 'MONTH')) = 'JUNE'
and TRIM(TO_CHAR(hire_date, 'DAY')) = 'TUESDAY';





SELECT last_name, first_name, ceil((SYSDATE - hire_date)/7) as weeks FROM employees 
  order by employee_id;

SELECT last_name, first_name, ceil((SYSDATE - hire_date)/7) as weeks FROM employees 
where ceil((SYSDATE - hire_date)/7) >= 480;

SELECT last_name, first_name, hire_date, add_months(hire_date ,1) as weeks FROM employees ;
SELECT last_name, first_name, hire_date, hire_date + 30 as weeks FROM employees ;



update employees set hire_date = TO_DATE('2025-04-15','YYYY-MM-DD')
where employee_id in (3,4,5);

SELECT TO_CHAR(SYSDATE, 'DD-MON-YYYY HH24:MI:SS') FROM DUAL;-- Output: '12-MAY-2025 11:25:30'
-- Converts string to date
SELECT TO_DATE('12-MAY-2025', 'DD-MON-YYYY') FROM DUAL;
-- Converts string to number
SELECT TO_NUMBER('12345') FROM DUAL;

SELECT CURRENT_TIMESTAMP FROM DUAL;



select * from student;

-- General Functions
-- Returns 'N/A' if first value is NULL
SELECT NVL(NULL, 'N/A') FROM DUAL; -- 'N/A'
SELECT first_name, phone, NVL(phone, 'N/A') FROM student;

SELECT first_name, phone, NVL(grade_level, 0) FROM student;


-- Returns 'YES' if salary is NOT NULL, otherwise 'NO'
SELECT NVL2(grade_level, 'YES', 'NO') FROM student;


SELECT grade_level FROM student;

SELECT grade_level, 
       NVL2(grade_level, grade_level * 5 || ' ' || grade_level * 5, 'NO') AS result
FROM student;




SELECT NVL2(grade_level,TO_Char(grade_level * 5), 'NO') AS result
FROM student;

-- Returns NULL if both values are equal
SELECT NULLIF(first_name, last_name) FROM student; -- NULL

update student set last_name = 'David' where student_id = 4; 


Select trunc(round(156.00,-1),-1)  FROM DUAL;
Select trunc(160.00,1)  FROM DUAL;

select * from student;
-- Returns first non-null value

update student set last_name = null , First_name = null where student_id = 5; 

SELECT First_name, Last_name,COALESCE(First_name, Last_name, 'N/A') as coal FROM student; -- 'Saiful'

-- Nested Functions
-- Extracts substring and converts to uppercase
SELECT UPPER(SUBSTR('oracle', 2, 3)) FROM DUAL; 

-- Using Functions in a Query
-- Displays employee name in uppercase, salary rounded, and formatted hire date
SELECT 
  UPPER(ename) AS employee_name, 
  ROUND(salary, 2) AS rounded_salary, 
  TO_CHAR(hire_date, 'Month YYYY') AS hire_month 
FROM employees;

-- Practice Example
-- Create sample employees table
CREATE TABLE employees (
  emp_id NUMBER,
  ename VARCHAR2(50),
  salary NUMBER,
  hire_date DATE,
  commission_pct NUMBER
);

-- Query using NVL, INITCAP and ROUND
SELECT INITCAP(ename), SALARY, 
  NVL(commission_pct, 0), 
  ROUND(SALARY * 12 + NVL(commission_pct, 0)) AS ANNUAL_SAL 
FROM employees;