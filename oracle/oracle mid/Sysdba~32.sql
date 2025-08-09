
-- Create Departments table
CREATE TABLE departments (
    department_id   NUMBER PRIMARY KEY,
    department_name VARCHAR2(50)
);

-- Create emp123 table with department_id as a foreign key
CREATE TABLE emp123 (
    eid       NUMBER PRIMARY KEY,           -- Employee ID as primary key
    ename     VARCHAR2(50),               -- Employee name
    salary    NUMBER(10, 2),             -- Salary with 2 decimal places
    hire_date DATE,                   -- Hire date
    address   VARCHAR2(100),            -- Employee address
    dep_id    NUMBER,             -- Department ID (foreign key to departments)
    CONSTRAINT fk_department FOREIGN KEY ( dep_id )
    REFERENCES departments ( department_id )  -- Foreign key constraint
);



-- Insert sample data into departments table
INSERT INTO departments VALUES ( 10,
                                 'HR' );

INSERT INTO departments VALUES ( 20,
                                 'IT' );

INSERT INTO departments VALUES ( 30,
                                 'Finance' );

INSERT INTO departments VALUES ( 40,
                                 'Marketing' ); -- Department with no employees
INSERT INTO departments VALUES ( 50,
                                 'Accounting' );


select * from departments;


-- Insert sample data into emp123 table
INSERT INTO emp123 VALUES ( 1,
                            'John Doe',
                            75000.00,
                            TO_DATE('2020-01-15', 'YYYY-MM-DD'),
                            '1234 Elm St, Springfield',
                            10 );  -- HR

INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 2,
           'Jane Smith',
           95000.00,
           TO_DATE('2018-03-22', 'YYYY-MM-DD'),
           '5678 Oak Rd, Riverside',
           20 );  -- IT

INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 3,
           'Emily Johnson',
           85000.00,
           TO_DATE('2017-07-12', 'YYYY-MM-DD'),
           '910 Pine Ave, Forest City',
           30 );  -- Finance



-- Insert data for IT department (ID: 20)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 4,
           'Michael Brown',
           78000.00,
           TO_DATE('2019-01-15', 'YYYY-MM-DD'),
           '2345 Maple St, Green Valley',
           20 );  -- IT

-- Insert data for HR department (ID: 10)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 5,
           'Sarah Davis',
           67000.00,
           TO_DATE('2020-06-30', 'YYYY-MM-DD'),
           '3456 Elm St, Springville',
           10 );  -- HR

-- Insert data for Marketing department (ID: 40)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 6,
           'David Wilson',
           72000.00,
           TO_DATE('2021-03-05', 'YYYY-MM-DD'),
           '1234 Oak St, Hilltop',
           40 );  -- Marketing

-- Insert data for Accounting department (ID: 50)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address
) VALUES ( 7,
           'Olivia Clark',
           88000.00,
           TO_DATE('2019-09-20', 'YYYY-MM-DD'),
           '5678 Birch Rd, Westside' );  -- Accounting

-- Insert data for Finance department (ID: 30)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 8,
           'James Lee',
           95000.00,
           TO_DATE('2018-12-14', 'YYYY-MM-DD'),
           '6789 Cedar St, Lakeside',
           30 );  -- Finance

-- Insert data for IT department (ID: 20)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address
) VALUES ( 9,
           'Sophia Miller',
           65000.00,
           TO_DATE('2021-02-03', 'YYYY-MM-DD'),
           '8765 Pine St, Midtown' );  -- IT

-- Insert data for HR department (ID: 10)
INSERT INTO emp123 (
    eid,
    ename,
    salary,
    hire_date,
    address,
    dep_id
) VALUES ( 10,
           'Liam Williams',
           76000.00,
           TO_DATE('2017-11-10', 'YYYY-MM-DD'),
           '7890 Oak Blvd, Rivertown',
           10 );  -- HR




-- Commit the changes
COMMIT;