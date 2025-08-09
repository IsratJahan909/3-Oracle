CREATE TABLE table_name (
  column1 datatype [constraint],
  column2 datatype [constraint],
  ...
);


CREATE TABLE students_info (
  student_id NUMBER(5)  PRIMARY KEY,
  first_name VARCHAR2(100),
  last_name VARCHAR2(100) ,
  date_of_birth DATE,
  email VARCHAR2(100) ,
  is_active CHAR(1) DEFAULT 'Y'
);


SELECT constraint_name,
       column_name
FROM user_cons_columns
WHERE table_name = 'STUDENTS_INFO';

ALTER TABLE students_info DROP CONSTRAINT SYS_C007515;
ALTER TABLE students_info DROP CONSTRAINT SYS_C007517;

ALTER TABLE students_info MODIFY email NULL;


drop table students_info;

-- Add a column
ALTER TABLE students_info ADD phone_number VARCHAR2(15) ;
-- Modify a column
ALTER TABLE students_info ADD student_id NUMBER(10) GENERATED ALWAYS AS IDENTITY PRIMARY KEY;
ALTER TABLE students_info modify email VARCHAR2(100);
-- Drop a column
ALTER TABLE students_info DROP COLUMN student_id;

select * from students_info;

INSERT INTO students_info (
   first_name,
   last_name, 
   date_of_birth, 
   email, 
   is_active, 
   phone_number
)VALUES (
  'Arefin', 
  'gsfgs',  
  TO_DATE('2000-05-14', 'YYYY-MM-DD'), 
  'arefin.rahman2@email.com', 
  'Y', 
  '01711922516'
);





INSERT INTO students_info (
  student_id, first_name, last_name, date_of_birth, email, is_active
)VALUES (
  10005, 'Arefin', 'sfsfsf',  TO_DATE('2000-05-14', 'YYYY-MM-DD'), 'arefin.rahman3@email.com', 'Y'
);



INSERT INTO students_info (
  student_id, first_name, date_of_birth, email, is_active
)VALUES (
  10003, 'Arefin',   TO_DATE('2000-05-14', 'YYYY-MM-DD'), 'arefin.rahman1@email.com', 'Y'
);





INSERT ALL
  INTO students (first_name, last_name, email) VALUES ('Saiful', 'Islam', 'saiful@example.com')
  INTO students (first_name, last_name, email) VALUES ('Tamim', 'Iqbal', 'tamim@example.com')
  INTO students (first_name, last_name, email) VALUES ('Shakib', 'Al Hasan', 'shakib@example.com')
SELECT * FROM dual;



INSERT INTO students_info (
  student_id, first_name, last_name, date_of_birth, email, is_active
) VALUES (
  10001, 'Arefin', 'Rahman', TO_DATE('2000-05-14', 'YYYY-MM-DD'), 'arefin.rahman@email.com', 'Y'
);


//GENERATED ALWAYS AS IDENTITY
//TO_DATE('YYYY-MM-DD') is required — Oracle doesn't allow raw date strings.
-- Insert a student with all values provided
-- Insert a student without is_active (defaults to 'Y')
INSERT INTO students (
  student_id, first_name, last_name, date_of_birth, email
) VALUES (
  10002, 'Nabila', 'Sultana', TO_DATE('1999-12-20', 'YYYY-MM-DD'), 'nabila.sultana@email.com'
);

-- Insert a student using SYSDATE to generate current date as date_of_birth
INSERT INTO students (
  student_id, first_name, last_name, date_of_birth, email
) VALUES (
  10003, 'Tamim', 'Iqbal', SYSDATE, 'tamim.iqbal@email.com'
);

-- Insert a student with is_active set to 'N'
INSERT INTO students (
  student_id, first_name, last_name, date_of_birth, email, is_active
) VALUES (
  10004, 'Sumaiya', 'Haque', TO_DATE('2001-02-01', 'YYYY-MM-DD'), 'sumaiya.haque@email.com', 'N'
);


--NUMBER(p,s)	Numeric with precision and scale
--VARCHAR2(n)	Variable-length character string
--CHAR(n)	Fixed-length character string
--DATE	Stores date and time (up to seconds)
--CLOB	Character Large Object (for big text)
--BLOB	Binary Large Object (images, files)






CREATE TABLE departments (
  dept_id NUMBER PRIMARY KEY,
  dept_name VARCHAR2(100)
);

CREATE TABLE employees (
  emp_id NUMBER PRIMARY KEY,
  emp_name VARCHAR2(100),
  hire_date DATE,
  salary NUMBER(8, 2),
  dept_id NUMBER,
  CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


CREATE TABLE orders (
  order_id NUMBER PRIMARY KEY,
  order_date DATE DEFAULT SYSDATE,
  amount NUMBER(10, 2) CHECK (amount > 0),
  status VARCHAR2(20) NOT NULL
);
--DEFAULT SYSDATE → sets current date if not given.
--
--CHECK (amount > 0) → amount must be positive.
--
--NOT NULL → status cannot be left blank.


CREATE TABLE course_enrollments (
  student_id NUMBER,
  course_id NUMBER,
  enrollment_date DATE,
  PRIMARY KEY (student_id, course_id)
);


-- Add a column
ALTER TABLE students ADD phone_number VARCHAR2(15);

-- Modify a column
ALTER TABLE students MODIFY first_name VARCHAR2(100);

-- Drop a column
ALTER TABLE students DROP COLUMN phone_number;


DROP TABLE students;

CREATE TABLE student_backup AS
SELECT * FROM students;


CREATE TABLE orders (
  order_id NUMBER PRIMARY KEY,
  customer_id NUMBER,
  CONSTRAINT fk_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
    ON DELETE CASCADE
);
