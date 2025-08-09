
CREATE TABLE emp106588 (
    eid NUMBER GENERATED ALWAYS AS IDENTITY  PRIMARY KEY,           -- Employee ID as primary key
    ename VARCHAR2(50),               -- Employee name
    salary NUMBER(10, 2),             -- Salary, with 2 decimal places
    hire_date DATE,                   -- Hire date
    address VARCHAR2(100)             -- Employee address
);


INSERT INTO emp106588 (ename, salary, hire_date,address) 
VALUES ('Jane Smith', 95000.00, TO_DATE('2018-03-22', 'YYYY-MM-DD'), '5678 Oak Rd, Riverside');  -- IT
select ename,to_char(hire_date,'yyyy-mm-dd') from emp106588;
TRUNCATE TABLE emp106588;
commit;
TRUNCATE TABLE emp106588 ;
delete from emp106588 ;
drop table emp106588;



-- Create emp123 table with department_id as a foreign key
CREATE TABLE emp123 (
    eid NUMBER PRIMARY KEY,           -- Employee ID as primary key
    ename VARCHAR2(50),               -- Employee name
    salary NUMBER(10, 2),             -- Salary with 2 decimal places
    hire_date DATE,                   -- Hire date
    address VARCHAR2(100),            -- Employee address
    dep_id NUMBER,             -- Department ID (foreign key to departments)
    CONSTRAINT fk_department FOREIGN KEY (dep_id) REFERENCES departments(department_id)  -- Foreign key constraint
);


select * from emp123;
-- Create Departments table
CREATE TABLE departments (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(50)
);

-- Insert sample data into departments table
INSERT INTO departments VALUES (10, 'HR');
INSERT INTO departments VALUES (20, 'IT');
INSERT INTO departments VALUES (30, 'Finance');
INSERT INTO departments VALUES (40, 'Marketing'); -- Department with no employees
INSERT INTO departments VALUES (50, 'Accounting');

select * from emp123;
select dep_id, max(salary) from emp123 group by dep_id;

select * from emp123 where dep_id not in 
    (select department_id from departments where department_name in ('HR', 'IT'));

select * from departments;
-- Insert sample data into emp123 table
INSERT INTO emp123  
 VALUES (1, 
       'John Doe', 75000.00, 
        TO_DATE('2020-01-15', 'YYYY-MM-DD'), 
        '1234 Elm St, Springfield', 10);  -- HR



--select round() from do;
select DISTINCT dep_id from emp123;


-- 1. INNER JOIN Example
SELECT  e.ename, e.salary, d.department_name
FROM emp123 e
JOIN departments d ON e.dep_id = d.department_id;

-- 2. LEFT JOIN Example (LEFT OUTER JOIN)
SELECT e.eid, e.ename, d.department_name
FROM emp123 e
LEFT JOIN departments d
ON e.dep_id = d.department_id;

-- 3. RIGHT JOIN Example (RIGHT OUTER JOIN)
SELECT e.eid, e.ename, d.department_name
FROM emp123 e
RIGHT JOIN departments d
ON e.dep_id = d.department_id;

-- 4. FULL OUTER JOIN Example
SELECT e.eid, e.ename, d.department_name
FROM emp123 e
FULL JOIN departments d
ON e.dep_id = d.department_id;

-- 5. CROSS JOIN Example
SELECT e.eid, e.ename, d.department_name
FROM emp123 e
CROSS JOIN departments d;

-- 6. SELF JOIN Example
-- Assuming we have manager_id in emp123 to represent the manager of the employee
-- Add manager_id to emp123 if needed (commented out)
-- ALTER TABLE emp123 ADD (manager_id NUMBER);

select * from employees;

    select e.first_name emp_name, e.last_name, e.salary,
       m.first_name manager_name, 
       m.last_name 
       from employees e 
    join employees m on e.manager_id = m.employee_id
    where lower(m.first_name) = 'tommy';




SELECT e1.eid, e1.ename AS Employee, e2.ename AS Manager
FROM emp123 e1
LEFT JOIN emp123 e2
ON e1.manager_id = e2.eid;




SELECT e.eid, e.ename, d.department_name
FROM emp123 e
CROSS JOIN departments d;
-- 7. NATURAL JOIN Example

SELECT s.country_name, r.region_name
FROM countries s
NATURAL JOIN regions r;

//equi join
SELECT e.eid, e.ename, d.department_name
FROM emp123 e, departments d
where  e.dep_id = d.department_id;


