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
