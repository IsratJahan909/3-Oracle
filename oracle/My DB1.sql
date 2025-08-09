SELECT
    lpad('Saiful', 10, '*') AS padded_name
FROM
    dual;

SELECT
    rpad('Saiful', 10, '-') AS padded_name
FROM
    dual;

SELECT
    *
FROM
    employees
ORDER BY
    1;

SELECT
    first_name,
    last_name,
    manager_id,
    CASE manager_id
        WHEN 1 THEN
            'MD'
        WHEN 2 THEN
            'HR'
        WHEN 3 THEN
            'Accountant'
        ELSE
            'Cha'
    END AS manager_title
FROM
    employees
ORDER BY
    employee_id;

SELECT
    *
FROM
    products;

SELECT
    product_name,
    list_price,
    CASE
        WHEN list_price > 100
             AND list_price < 110 THEN
            'High'
        WHEN list_price BETWEEN 50 AND 100     THEN
            'Medium'
        WHEN list_price BETWEEN 5000 AND 10000 THEN
            'Medium2'
        ELSE
            'Low'
    END AS salary_grade
FROM
    products;

SELECT
    first_name,
    last_name,
    manager_id,
    CASE
        WHEN manager_id = 1 THEN
            'MD'
        WHEN manager_id = 2 THEN
            'HR'
        WHEN manager_id IS NULL THEN
            'Accountant'
        ELSE
            'Cha'
    END AS manager_title
FROM
    employees
ORDER BY
    employee_id;



SELECT
    first_name,
    last_name,
    manager_id,
    CASE manager_id
        WHEN 1 THEN            'MD'
        WHEN 2 THEN            'HR'
        WHEN 3 THEN            'Accountant'
        ELSE     'Cha'
    END AS manager_title
FROM
    employees
ORDER BY
    employee_id;



SELECT
    last_name,
    manager_id,
    decode(manager_id, 
        1, 'Administration', 
        2, 'Marketing',
        3, 'Purchasing', 
        'Other') 
        AS department_name
FROM  employees ORDER BY employee_id;

ALTER TABLE employees ADD salary NUMBER(10,2);
update employees set salary = nvl(manager_id,0) * 5000;






SELECT
    first_name,
    last_name,
    manager_id,
    decode(manager_id, 1, 'MD', 2, 'HR',
           3, 'Accountant', 'Cha') AS manager_title
FROM
    employees
ORDER BY
    employee_id;
    
    
    
    
    
SELECT SUM(salary) AS total_salary
FROM employees;


SELECT AVG(salary) AS average_salary
FROM employees;


SELECT MAX(salary) AS highest_salary, MIN(salary) AS lowest_salary,
       AVG(salary) AS AVG_salary, SUM(salary) AS SUM_salary
FROM employees
where job_title in ('Programmer','Accountant', 'Purchasing Clerk');

--select first_name, Last_name, min(hire_date) from employees
--group by first_name,Last_name order by 2;


select * from employees where hire_date = (select min(hire_date) from employees);


select job_title, manager_id, count(*) as count, avg(salary),sum(salary) from employees 
group by manager_id, job_title order by job_title;







select * from employees order by hire_date;


SELECT COUNT(*) AS total_employees
FROM employees;


SELECT department_id, SUM(salary) AS dept_total_salary
FROM employees
GROUP BY department_id;


SELECT department_id, COUNT(*) AS num_employees
FROM employees
GROUP BY department_id;


SELECT department_id, SUM(salary)
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 10000;


SELECT STDDEV(salary) AS salary_stddev
FROM employees;

SELECT VARIANCE(salary) AS salary_variance
FROM employees;

SELECT department_id, LISTAGG(emp_id, ', ') WITHIN GROUP (ORDER BY emp_id) AS employee_list
FROM employees
GROUP BY department_id;

SELECT department_id, SUM(salary)
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 10000;

    