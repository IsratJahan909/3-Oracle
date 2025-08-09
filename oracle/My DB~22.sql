
-- First login as SYSDBA to the container
sqlplus sys/YourPassword@localhost:1521/ORCL as sysdba

-- Now switch to the PDB
ALTER SESSION SET CONTAINER = ORCLPDB1;



-- 1. Create a user (i.e., schema owner)
CREATE USER saiful_schema IDENTIFIED BY Root123;

-- 2. Grant privileges to the user
GRANT CONNECT, RESOURCE TO saiful_schema;

-- Optional: Allow user to create tables in their own schema
-- You can also grant UNLIMITED TABLESPACE if needed
ALTER USER saiful_schema DEFAULT TABLESPACE USERS;
ALTER USER saiful_schema QUOTA UNLIMITED ON USERS;

-- 3. Verify user (if you’re DBA)
-- SELECT username, account_status FROM dba_users WHERE username = 'SAIFUL_SCHEMA';

-- 4. Log in as the new schema (in SQL*Plus, SQL Developer, etc)
-- Username: saiful_schema
-- Password: StrongPass123
-- ⚠️ Run this as a DBA or SYS user

-- 1. Grant CONNECT and RESOURCE (basic roles for development)
GRANT CONNECT, RESOURCE TO saiful_schema;

-- 2. Grant unlimited space on the default tablespace
ALTER USER saiful_schema DEFAULT TABLESPACE USERS;
ALTER USER saiful_schema QUOTA UNLIMITED ON USERS;

-- 3. Grant create privileges for all major objects
GRANT
  CREATE SESSION,
  CREATE TABLE,
  CREATE VIEW,
  CREATE SEQUENCE,
  CREATE SYNONYM,
  CREATE PROCEDURE,
  CREATE TRIGGER,
  CREATE TYPE,
  CREATE MATERIALIZED VIEW,
  CREATE DATABASE LINK
TO saiful_schema;

-- 4. Grant SELECT ANY TABLE (be careful with this in prod)
GRANT SELECT ANY TABLE TO saiful_schema;

-- 5. Optional: If you want to allow dropping objects owned by others (DBA-level stuff!)
-- GRANT DROP ANY TABLE TO saiful_schema;

-- 6. Optional: Grant ALL privileges (not usually recommended except for DEV)
-- GRANT ALL PRIVILEGES TO saiful_schema;

-- ✅ Done. Login as saiful_schema and test creating tables.
-- Log in as saiful_schema
CREATE TABLE test_table (
  id NUMBER PRIMARY KEY,
  name VARCHAR2(100)
);

INSERT INTO test_table VALUES (1, 'Saiful');
SELECT * FROM test_table;
