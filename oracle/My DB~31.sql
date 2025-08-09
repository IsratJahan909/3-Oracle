

//1
CREATE TABLE emp106588 (
    eid        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ename      VARCHAR2(100),
    salary     NUMBER(10, 2),
    hire_date  DATE,
    address    VARCHAR2(255)
);

//2
ALTER TABLE emp106588 ADD (dep_id NUMBER);


//3
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Alice Ahmed', 10000, TO_DATE('2021-01-01', 'YYYY-MM-DD'), 'Dhaka', 10);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Arafat Hossain', 8000, TO_DATE('2022-03-05', 'YYYY-MM-DD'), 'Chittagong', 20);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Bobby Khan', 7500, TO_DATE('2020-05-15', 'YYYY-MM-DD'), 'Khulna', 10);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Catherine Dey', 12000, TO_DATE('2019-11-30', 'YYYY-MM-DD'), 'Sylhet', 20);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Ashik Rahman', 9000, TO_DATE('2023-02-01', 'YYYY-MM-DD'), 'Barisal', 80);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Zinia Akter', 8500, TO_DATE('2021-08-21', 'YYYY-MM-DD'), 'Dhaka', 30);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Tanvir Hasan', 7000, TO_DATE('2020-12-10', 'YYYY-MM-DD'), 'Rangpur', 10);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Anika Sultana', 13000, TO_DATE('2022-07-01', 'YYYY-MM-DD'), 'Sylhet', 80);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Rafiq Islam', 9500, TO_DATE('2018-04-14', 'YYYY-MM-DD'), 'Khulna', 20);
INSERT INTO emp106588 (ename, salary, hire_date, address, dep_id) VALUES ('Adnan Chowdhury', 11000, TO_DATE('2017-09-09', 'YYYY-MM-DD'), 'Rajshahi', 80);


//4
SELECT * 
FROM emp106588 
WHERE ename LIKE 'A%';


//5
SELECT ename, salary 
FROM emp106588
WHERE salary = (select min(salary) from emp106588);//7500



//6
SELECT dep_id, 
    AVG(salary) AS avg_salary
FROM emp106588
GROUP BY dep_id
HAVING MAX(salary) > 12000;


//7
CREATE OR REPLACE VIEW emp_view_106588 AS
SELECT 
    e.ename,
    d.dept_name,
    e.salary
FROM 
    emp106588 e
JOIN 
    departments d ON e.dept_id = d.dept_id
WHERE 
    e.dept_id = 80;
