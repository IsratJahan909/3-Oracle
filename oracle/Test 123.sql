-- ============================================================================
-- Oracle SQL Script: Creating and Managing Tables
-- Author: Saiful's Assistant (GPT 😎)
-- ============================================================================

-- 1️⃣ Drop tables if they already exist
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE employees CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE departments CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

-- 2️⃣ Create 'departments' table
CREATE TABLE departments5 (
  dept_id     NUMBER PRIMARY KEY,
  dept_name   VARCHAR2,
  name char(2000)
);

---------Date
CREATE TABLE test_date (
  event_name VARCHAR2(50),
  event_time DATE
);

INSERT INTO test_date VALUES ('Meeting', TO_DATE('2025-05-05 14:30:00', 'YYYY-DD-MM HH24:MI:SS'));
INSERT INTO test_date VALUES ('Meeting', date '2025-05-27');

SELECT * FROM test_date;

SELECT event_name,
  TO_CHAR(event_time, 'YYYY-MM-DD HH24:MI:SS') AS full_datetime
FROM 
  test_date;


CREATE TABLE test_timestamp (
  action_name VARCHAR2(50),
  action_time TIMESTAMP
);

INSERT INTO test_timestamp VALUES ('Login', SYSTIMESTAMP);

SELECT * FROM test_timestamp;

CREATE TABLE test_tz (
  session_name VARCHAR2(50),
  session_time TIMESTAMP WITH TIME ZONE
);

INSERT INTO test_tz VALUES ('Zoom Call', SYSTIMESTAMP);

SELECT * FROM test_tz;

CREATE TABLE test_local_tz (
  task_name VARCHAR2(50),
  task_time TIMESTAMP WITH LOCAL TIME ZONE
);

INSERT INTO test_local_tz VALUES ('Deploy', SYSTIMESTAMP);

SELECT * FROM test_local_tz;


CREATE TABLE test_interval_ym (
  contract_name VARCHAR2(50),
  duration INTERVAL YEAR TO MONTH);


INSERT INTO test_interval_ym VALUES ('Lease', INTERVAL '2-6' YEAR TO MONTH);

SELECT * FROM test_interval_ym ;

CREATE TABLE test_interval_ds (
  downtime_reason VARCHAR2(50),
  downtime INTERVAL DAY TO SECOND
);

INSERT INTO test_interval_ds VALUES ('Power Cut', INTERVAL '1 02:30:10.5' DAY TO SECOND);

SELECT * FROM test_interval_ds;


select * from test.employees;

-- 3️⃣ Create 'employees' table with constraints
CREATE TABLE employees (
  emp_id     NUMBER PRIMARY KEY,
  emp_name   VARCHAR2(100) NOT NULL,
  email      VARCHAR2(100) UNIQUE,
  hire_date  DATE DEFAULT SYSDATE,
  salary     NUMBER(10, 2) CHECK (salary > 0),
  dept_id    NUMBER,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
    ON DELETE SET NULL
);

SELECT * FROM all_constraints WHERE table_name = 'EMPLOYEES';

-- 4️⃣ Insert sample data
INSERT INTO departments VALUES (10, 'IT');
INSERT INTO departments VALUES (20, 'HR');
INSERT INTO departments VALUES (25, 'Accounting');

select * from departments;

INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (1, 'Alice', 'alice@xyz.com', 60000, 10);
INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (2, 'Bob', 'bob@xyz.com', 50000, 20);
INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (3, 'Jon', 'jon@xyz.com', 70000, 20);
INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (4, 'Doy', 'doy@xyz.com', 30000, 25);
INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (5, 'Jon-Doy', 'Jondoy@xyz.com', 30000, 25);


delete from departments where dept_id = 25;
select * from employees;
select * from departments;

-- 5️⃣ Alter table: Add a new column
ALTER TABLE employees ADD phone VARCHAR2(15);

-- 6️⃣ Alter table: Modify a column (increase name size)
ALTER TABLE employees MODIFY emp_name VARCHAR2(150);

-- 7️⃣ Alter table: Drop a column
ALTER TABLE employees DROP COLUMN phone;

-- 8️⃣ Rename table
ALTER TABLE employees RENAME TO staff;

-- 9️⃣ Rename column (Oracle 12c+ only)
ALTER TABLE staff RENAME COLUMN emp_name TO full_name;



-- 🔟 Comment on table and column
COMMENT ON TABLE employees IS 'Stores employees member info';
COMMENT ON COLUMN employees.salary IS 'Monthly salary in USD';

-- 🔁 View table and column comments
-- SELECT * FROM user_tab_comments WHERE table_name = 'STAFF';
-- SELECT * FROM user_col_comments WHERE table_name = 'STAFF';

-- 1️⃣1️⃣ Truncate table (deletes all rows, keeps structure)
-- TRUNCATE TABLE staff;

-- 1️⃣2️⃣ Drop table
 DROP TABLE staff;

-- 1️⃣3️⃣ See tables you've created (for current user)
-- SELECT table_name FROM user_tables;

-- ✅ Select from final version of staff table
SELECT * FROM staff;

-- ✅ Select from departments
SELECT * FROM departments;



-- MAIN DATABASE OBJECTS DEMONSTRATION

-- 1. TABLE: Stores structured data
CREATE TABLE employees (
  employee_id     NUMBER(5),       -- Primary Key
  first_name      VARCHAR2(50),
  last_name       VARCHAR2(50) NOT NULL,
  hire_date       DATE,
  salary          NUMBER(8,2),
  department_id   NUMBER(4),
  CONSTRAINT emp_pk PRIMARY KEY (employee_id)
);

-- 2. VIEW: Virtual table for filtered data
CREATE VIEW emp_view AS
SELECT employee_id, first_name, last_name
FROM employees
WHERE salary > 5000;



CREATE VIEW emp_view AS
SELECT  e.emp_name, e.email, d.dept_name, e.dept_id
FROM employees e left join departments d on e.dept_id = d.dept_id;

SELECT  emp_name, email, dept_name
FROM emp_view;

SELECT  e.emp_id, d.dept_name
FROM employees e left join departments d on e.dept_id = d.dept_id;


-- 3. INDEX: Speeds up data retrieval
CREATE INDEX idx_emp_dept ON employees(emp_name);

SELECT * FROM employees WHERE UPPER(emp_name) = 'SAIFUL';

-- 4. SEQUENCE: Auto-generates numeric values
CREATE SEQUENCE emp_seq START WITH 1001 INCREMENT BY 1;


-- 1. Drop old objects if they exist (optional but clean

-- 2. Create a custom SEQUENCE
CREATE SEQUENCE seq_emp_id
  START WITH     1     
  INCREMENT BY   2        
  MAXVALUE       10
  MINVALUE 1
  CYCLE
  CACHE 2;
  
  
  
  CREATE SEQUENCE id_seq
    INCREMENT BY 10
    START WITH 10
    MINVALUE 10
    MAXVALUE 100
    CYCLE
    CACHE 2;
  
  select seq_emp_id.NEXTVAL from dual;
  select seq_emp_id.CURRVAL from dual;

  drop SEQUENCE seq_emp_id;


INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (seq_emp_id.NEXTVAL, 'Jon-Doy', 'Jonhdoy1@xyz.com', 30000, 20);

INSERT INTO emp (emp_id, emp_name, email, salary, dept_id)
VALUES (999 , 'Jon-Doys', 'Jonhdoydsf19@xyz.com', 30000, 20);


select seq_emp_id.NEXTVAL from dual;
drop SEQUENCE seq_emp_id;

select * from emp;


-- 5. View the inserted data
--SELECT * FROM employees_custom;




-- 5. SYNONYM: Alternate name for a table
CREATE SYNONYM emp FOR employees;


-- 6. PROCEDURE: Stored block of code
CREATE OR REPLACE PROCEDURE emp_salary_in(p_id NUMBER, p_amount NUMBER) AS
BEGIN
  UPDATE employees SET salary = salary + p_amount WHERE emp_id = p_id;
END;

BEGIN
 emp_salary_in(4,-20000);
END;

CREATE OR REPLACE PROCEDURE square_number (
    p_outp in OUT NUMBER
) IS
BEGIN
    p_outp := p_outp * p_outp;
END;

SET SERVEROUTPUT ON;


DECLARE 
result NUMBER :=5;
BEGIN
    square_number(result);
    DBMS_OUTPUT.PUT_LINE('Square of ' || result );
END;
/




DECLARE
  v_input  NUMBER := 6;
  v_output NUMBER;
BEGIN
  square_number(v_input, v_output);
  DBMS_OUTPUT.PUT_LINE('Square of ' || v_input || ' is: ' || v_output);
END;
/





SELECT result FROM dual;




SELECT * FROM employees;



-- 7. FUNCTION: Returns a value
CREATE OR REPLACE FUNCTION get_annual_salary(p_id NUMBER) RETURN NUMBER AS
  v_salary NUMBER;
BEGIN
  SELECT salary * 12 INTO v_salary FROM employees WHERE emp_id = p_id;
  RETURN v_salary;
END;
/

SELECT get_annual_salary(emp.emp_id) AS annual_salary FROM employees emp;


-- 8. TRIGGER: Fires automatically on events
CREATE OR REPLACE TRIGGER trg_before_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
  :NEW.employee_id := emp_seq.NEXTVAL;
END;
/

-- ORACLE DATA TYPES EXAMPLES

-- Basic data types in a demo table
CREATE TABLE data_types_demo (
  id            NUMBER(3),              -- Numeric
  name          VARCHAR2(100),          -- Variable character
  code          CHAR(5),                -- Fixed character
  price         NUMBER(7,2),            -- Numeric with decimal
  description   CLOB,                   -- Large text
  created_date  DATE,                   -- Date & time
  updated_at    TIMESTAMP,              -- Date with fractional seconds
  duration      INTERVAL DAY(2) TO SECOND(6), -- Time span
  image_data    BLOB                    -- Binary data
);

-- INSERT sample data
INSERT INTO employees (first_name, last_name, hire_date, salary, department_id)
VALUES ('John', 'Doe', SYSDATE, 5500, 10);

-- SELECT from table and view
SELECT * FROM employees;
SELECT * FROM emp_view;



------------------------------

-- DROP TABLES IF EXISTS (clean slate for testing)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE orders CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE customers CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE children_setnull CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE parents_setnull CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE children_update_trigger CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE parents_update_trigger CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

-- 1. ON DELETE CASCADE example

CREATE TABLE customers (
  customer_id NUMBER PRIMARY KEY,
  customer_name VARCHAR2(100)
);

CREATE TABLE orders (
  order_id NUMBER PRIMARY KEY,
  order_date DATE,
  customer_id NUMBER,
  CONSTRAINT fk_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
    ON DELETE CASCADE
);

-- 2. ON DELETE SET NULL example

CREATE TABLE parents_setnull (
  parent_id NUMBER PRIMARY KEY,
  parent_name VARCHAR2(50)
);

CREATE TABLE children_setnull (
  child_id NUMBER PRIMARY KEY,
  parent_id NUMBER,
  CONSTRAINT fk_setnull
    FOREIGN KEY (parent_id)
    REFERENCES parents_setnull(parent_id)
    ON DELETE SET NULL
);

-- 3. Simulating ON UPDATE CASCADE using a trigger

CREATE TABLE parents_update_trigger (
  parent_id NUMBER PRIMARY KEY,
  parent_name VARCHAR2(50)
);

CREATE TABLE children_update_trigger (
  child_id NUMBER PRIMARY KEY,
  parent_id NUMBER,
  CONSTRAINT fk_update_sim
    FOREIGN KEY (parent_id)
    REFERENCES parents_update_trigger(parent_id)
);

-- Trigger to simulate ON UPDATE CASCADE




CREATE [OR REPLACE] TRIGGER trigger_name
{BEFORE | AFTER | INSTEAD OF}
{INSERT | UPDATE | DELETE}
ON table_name
[FOR EACH ROW]
BEGIN
  -- trigger logic goes here
END;
/


CREATE TABLE employee_log (
  log_id       NUMBER GENERATED ALWAYS AS IDENTITY,
  emp_id       NUMBER,
  action       VARCHAR2(20),
  log_date     DATE
);


CREATE OR REPLACE TRIGGER trg_log_new_employee
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
  INSERT INTO employee_log (emp_id, action, log_date)
  VALUES (:NEW.emp_id, 'INSERTED', SYSDATE);
END;
/

CREATE OR REPLACE TRIGGER trg_log_salary_update
AFTER UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
  INSERT INTO employee_log (emp_id, action, log_date)
  VALUES (:NEW.emp_id, 'SALARY UPDATED'|| :NEW.salary, SYSDATE);
END;
/

select * from employees;
select * from employee_log;

INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (92, 'Jon-Doy', 'Jondoy92@xyz.com', 30000, 20);

update employees set salary = 1000 where emp_id = 92;



ALTER TRIGGER trg_log_new_employee DISABLE;
ALTER TRIGGER trg_log_new_employee ENABLE;


CREATE OR REPLACE TRIGGER trg_block_delete
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
  RAISE_APPLICATION_ERROR(-20001, 'Deleting employees is not allowed!');
END;
/








CREATE OR REPLACE TRIGGER trg_update_parent_id
AFTER UPDATE OF parent_id ON parents_update_trigger
FOR EACH ROW
BEGIN
  UPDATE children_update_trigger
  SET parent_id = :NEW.parent_id
  WHERE parent_id = :OLD.parent_id;
END;
/

-- INSERT sample data

-- For ON DELETE CASCADE
INSERT INTO customers VALUES (1, 'John');
INSERT INTO orders VALUES (101, SYSDATE, 1);
INSERT INTO orders VALUES (102, SYSDATE, 1);

-- For ON DELETE SET NULL
INSERT INTO parents_setnull VALUES (10, 'Parent A');
INSERT INTO children_setnull VALUES (201, 10);

-- For UPDATE CASCADE simulation
INSERT INTO parents_update_trigger VALUES (100, 'Old Parent');
INSERT INTO children_update_trigger VALUES (301, 100);

-- TESTING THE CASCADES

-- ON DELETE CASCADE: This will delete both orders for customer 1
DELETE FROM customers WHERE customer_id = 1;

-- ON DELETE SET NULL: This will set parent_id = NULL in children_setnull
DELETE FROM parents_setnull WHERE parent_id = 10;

-- Simulate ON UPDATE CASCADE: This will update child's foreign key
UPDATE parents_update_trigger
SET parent_id = 101
WHERE parent_id = 100;



select * from "TEST".EMPLOYEES;

SELECT username FROM all_users WHERE username = 'TEST';
SELECT table_name FROM all_tables WHERE owner = 'TEST';

-- Clean slate (DROP TABLES if they exist)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE employees CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE departments CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE users CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE products CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE accounts CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

--------------------------------------------------------------------------------
-- 1. PRIMARY KEY and NOT NULL constraint (also default)
--------------------------------------------------------------------------------
CREATE TABLE departments (
  dept_id     NUMBER CONSTRAINT pk_departments PRIMARY KEY,
  dept_name   VARCHAR2(100) CONSTRAINT nn_dept_name NOT NULL
);

--------------------------------------------------------------------------------
-- 2. FOREIGN KEY with ON DELETE CASCADE
--------------------------------------------------------------------------------
CREATE TABLE employees (
  emp_id      NUMBER CONSTRAINT pk_employees PRIMARY KEY,
  emp_name    VARCHAR2(50) CONSTRAINT nn_emp_name NOT NULL,
  email       VARCHAR2(100) ,
  salary      NUMBER,
  dept_id     NUMBER,
  hire_date   DATE DEFAULT SYSDATE,
  CONSTRAINT fk_emp_dept FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
    ON DELETE CASCADE
);

--------------------------------------------------------------------------------
-- 3. UNIQUE constraint on email
--------------------------------------------------------------------------------
ALTER TABLE employees
ADD CONSTRAINT uk_emp_email unique (email);

ALTER TABLE employees
MODIFY salary NOT NULL;


--------------------------------------------------------------------------------
-- 4. CHECK constraint on salary
--------------------------------------------------------------------------------
ALTER TABLE employees
ADD CONSTRAINT ck_salary_positive CHECK (salary > 0);

--------------------------------------------------------------------------------
-- 5. DEFAULT constraint on status column (with another example table)
--------------------------------------------------------------------------------
CREATE TABLE accounts (
  acc_id   NUMBER PRIMARY KEY,
  status   VARCHAR2(20) DEFAULT 'ACTIVE'
);

--------------------------------------------------------------------------------
-- 6. Another example table to show NOT NULL and CHECK together
--------------------------------------------------------------------------------
CREATE TABLE products (
  product_id   NUMBER PRIMARY KEY,
  product_name VARCHAR2(100) NOT NULL,
  price        NUMBER CONSTRAINT ck_price CHECK (price > 0)
);

--------------------------------------------------------------------------------
-- 7. UNIQUE example (no duplicate usernames allowed)
--------------------------------------------------------------------------------
CREATE TABLE users (
  user_id    NUMBER PRIMARY KEY,
  username   VARCHAR2(50) CONSTRAINT uk_username UNIQUE,
  password   VARCHAR2(100) NOT NULL
);

--------------------------------------------------------------------------------
-- INSERT sample data
--------------------------------------------------------------------------------

-- Departments
INSERT INTO departments VALUES (1, 'HR');
INSERT INTO departments VALUES (2, 'IT');

-- Employees
INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (101, 'Alice', 'alice@example.com', 50000, 1);

INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (102, 'Bob', 'bob@example.com', 60000, 2);

-- Accounts
INSERT INTO accounts (acc_id) VALUES (1001);  -- default 'ACTIVE'

-- Products
INSERT INTO products VALUES (1, 'Laptop', 1200);
INSERT INTO products VALUES (2, 'Mouse', 25);

-- Users
INSERT INTO users VALUES (1, 'saiful', 'pass123');
INSERT INTO users VALUES (2, 'john_doe', 'secure123');

--------------------------------------------------------------------------------
-- Query inserted data (optional test)
--------------------------------------------------------------------------------
-- SELECT * FROM departments;
-- SELECT * FROM employees;
-- SELECT * FROM accounts;
-- SELECT * FROM products;
-- SELECT * FROM users;



SELECT SIGN(100), SIGN(0), SIGN(-99) FROM dual;

CREATE TABLE articles (
  article_id NUMBER,
  content LONG
);

CREATE TABLE articles (
  article_id NUMBER,
  content CLOB
);

SELECT EXP(1), EXP(2), EXP(3) FROM dual;

SELECT SIN(0) AS sin_0,
       SIN(3.14159/2) AS sin_90_deg,
       SIN(3.14159) AS sin_180_deg
FROM dual;
SELECT
  SIN(ACOS(-1)/2) AS sin_90,
  COS(0) AS cos_0,
  TAN(ACOS(-1)/4) AS tan_45
FROM dual;


-- ============================================================================
-- Oracle SQL Script: Creating and Managing Tables
-- Author: Saiful's Assistant (GPT 😎)
-- ============================================================================

-- 1️⃣ Drop tables if they already exist
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE employees CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE departments CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

-- 2️⃣ Create 'departments' table
CREATE TABLE departments (
  dept_id     NUMBER PRIMARY KEY,
  dept_name   VARCHAR2(100) NOT NULL
);

select * from test.employees;

-- 3️⃣ Create 'employees' table with constraints
CREATE TABLE employees (
  emp_id     NUMBER PRIMARY KEY,
  emp_name   VARCHAR2(100) NOT NULL,
  email      VARCHAR2(100) UNIQUE,
  hire_date  DATE DEFAULT SYSDATE,
  salary     NUMBER(10, 2) CHECK (salary > 0),
  dept_id    NUMBER,
  CONSTRAINT fk_dept FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
    ON DELETE SET NULL
);

-- 4️⃣ Insert sample data
INSERT INTO departments VALUES (10, 'IT');
INSERT INTO departments VALUES (20, 'HR');

INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (1, 'Alice', 'alice@xyz.com', 60000, 10);

INSERT INTO employees (emp_id, emp_name, email, salary, dept_id)
VALUES (2, 'Bob', 'bob@xyz.com', 50000, 20);

-- 5️⃣ Alter table: Add a new column
ALTER TABLE employees ADD phone VARCHAR2(15);

-- 6️⃣ Alter table: Modify a column (increase name size)
ALTER TABLE employees MODIFY emp_name VARCHAR2(150);

-- 7️⃣ Alter table: Drop a column
ALTER TABLE employees DROP COLUMN phone;

-- 8️⃣ Rename table
ALTER TABLE employees RENAME TO staff;

-- 9️⃣ Rename column (Oracle 12c+ only)
ALTER TABLE staff RENAME COLUMN emp_name TO full_name;

-- 🔟 Comment on table and column
COMMENT ON TABLE staff IS 'Stores staff member info';
COMMENT ON COLUMN staff.salary IS 'Monthly salary in USD';

-- 🔁 View table and column comments
-- SELECT * FROM user_tab_comments WHERE table_name = 'STAFF';
-- SELECT * FROM user_col_comments WHERE table_name = 'STAFF';

-- 1️⃣1️⃣ Truncate table (deletes all rows, keeps structure)
-- TRUNCATE TABLE staff;

-- 1️⃣2️⃣ Drop table
-- DROP TABLE staff CASCADE CONSTRAINTS;

-- 1️⃣3️⃣ See tables you've created (for current user)
-- SELECT table_name FROM user_tables;

-- ✅ Select from final version of staff table
SELECT * FROM staff;

-- ✅ Select from departments
SELECT * FROM departments;



-- MAIN DATABASE OBJECTS DEMONSTRATION

-- 1. TABLE: Stores structured data
CREATE TABLE employees (
  employee_id     NUMBER(5),       -- Primary Key
  first_name      VARCHAR2(50),
  last_name       VARCHAR2(50) NOT NULL,
  hire_date       DATE,
  salary          NUMBER(8,2),
  department_id   NUMBER(4),
  CONSTRAINT emp_pk PRIMARY KEY (employee_id)
);

-- 2. VIEW: Virtual table for filtered data
CREATE VIEW emp_view AS
SELECT employee_id, first_name, last_name
FROM employees
WHERE salary > 5000;

-- 3. INDEX: Speeds up data retrieval
CREATE INDEX idx_emp_dept ON employees(department_id);

-- 4. SEQUENCE: Auto-generates numeric values
CREATE SEQUENCE emp_seq START WITH 1001 INCREMENT BY 1;

-- 5. SYNONYM: Alternate name for a table
CREATE SYNONYM emp FOR employees;

-- 6. PROCEDURE: Stored block of code
CREATE OR REPLACE PROCEDURE give_raise(p_id NUMBER, p_amount NUMBER) AS
BEGIN
  UPDATE employees SET salary = salary + p_amount WHERE employee_id = p_id;
END;
/

-- 7. FUNCTION: Returns a value
CREATE OR REPLACE FUNCTION get_annual_salary(p_id NUMBER) RETURN NUMBER AS
  v_salary NUMBER;
BEGIN
  SELECT salary * 12 INTO v_salary FROM employees WHERE employee_id = p_id;
  RETURN v_salary;
END;
/

-- 8. TRIGGER: Fires automatically on events
CREATE OR REPLACE TRIGGER trg_before_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
  :NEW.employee_id := emp_seq.NEXTVAL;
END;
/

-- ORACLE DATA TYPES EXAMPLES

-- Basic data types in a demo table
CREATE TABLE data_types_demo (
  id            NUMBER(3),              -- Numeric
  name          VARCHAR2(100),          -- Variable character
  code          CHAR(5),                -- Fixed character
  price         NUMBER(7,2),            -- Numeric with decimal
  description   CLOB,                   -- Large text
  created_date  DATE,                   -- Date & time
  updated_at    TIMESTAMP,              -- Date with fractional seconds
  duration      INTERVAL DAY(2) TO SECOND(6), -- Time span
  image_data    BLOB                    -- Binary data
);

-- INSERT sample data
INSERT INTO employees (first_name, last_name, hire_date, salary, department_id)
VALUES ('John', 'Doe', SYSDATE, 5500, 10);

-- SELECT from table and view
SELECT * FROM employees;
SELECT * FROM emp_view;



------------------------------

-- DROP TABLES IF EXISTS (clean slate for testing)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE orders CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE customers CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE children_setnull CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE parents_setnull CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE children_update_trigger CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE parents_update_trigger CASCADE CONSTRAINTS';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

-- 1. ON DELETE CASCADE example

CREATE TABLE customers (
  customer_id NUMBER PRIMARY KEY,
  customer_name VARCHAR2(100)
);

CREATE TABLE orders (
  order_id NUMBER PRIMARY KEY,
  order_date DATE,
  customer_id NUMBER,
  CONSTRAINT fk_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
    ON DELETE CASCADE
);

-- 2. ON DELETE SET NULL example

CREATE TABLE parents_setnull (
  parent_id NUMBER PRIMARY KEY,
  parent_name VARCHAR2(50)
);

CREATE TABLE children_setnull (
  child_id NUMBER PRIMARY KEY,
  parent_id NUMBER,
  CONSTRAINT fk_setnull
    FOREIGN KEY (parent_id)
    REFERENCES parents_setnull(parent_id)
    ON DELETE SET NULL
);

-- 3. Simulating ON UPDATE CASCADE using a trigger

CREATE TABLE parents_update_trigger (
  parent_id NUMBER PRIMARY KEY,
  parent_name VARCHAR2(50)
);

CREATE TABLE children_update_trigger (
  child_id NUMBER PRIMARY KEY,
  parent_id NUMBER,
  CONSTRAINT fk_update_sim
    FOREIGN KEY (parent_id)
    REFERENCES parents_update_trigger(parent_id)
);

-- Trigger to simulate ON UPDATE CASCADE
CREATE OR REPLACE TRIGGER trg_update_parent_id
AFTER UPDATE OF parent_id ON parents_update_trigger
FOR EACH ROW
BEGIN
  UPDATE children_update_trigger
  SET parent_id = :NEW.parent_id
  WHERE parent_id = :OLD.parent_id;
END;
/

-- INSERT sample data

-- For ON DELETE CASCADE
INSERT INTO customers VALUES (1, 'John');
INSERT INTO orders VALUES (101, SYSDATE, 1);
INSERT INTO orders VALUES (102, SYSDATE, 1);

-- For ON DELETE SET NULL
INSERT INTO parents_setnull VALUES (10, 'Parent A');
INSERT INTO children_setnull VALUES (201, 10);

-- For UPDATE CASCADE simulation
INSERT INTO parents_update_trigger VALUES (100, 'Old Parent');
INSERT INTO children_update_trigger VALUES (301, 100);

-- TESTING THE CASCADES

-- ON DELETE CASCADE: This will delete both orders for customer 1
DELETE FROM customers WHERE customer_id = 1;

-- ON DELETE SET NULL: This will set parent_id = NULL in children_setnull
DELETE FROM parents_setnull WHERE parent_id = 10;

-- Simulate ON UPDATE CASCADE: This will update child's foreign key
UPDATE parents_update_trigger
SET parent_id = 101
WHERE parent_id = 100;

