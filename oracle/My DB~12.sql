
alter pluggable database ORCLPDB open;

ALTER SESSION SET CONTAINER = ORCLPDB;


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
  email       VARCHAR2(100),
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
ADD CONSTRAINT uk_emp_email UNIQUE (email);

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
