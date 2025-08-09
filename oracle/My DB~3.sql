
SELECT * FROM STUDENT
WHERE GRADE_LEVEL IS NULL;


SELECT * FROM STUDENT
WHERE GRADE_LEVEL IS NOT NULL;


SELECT * FROM STUDENT
WHERE MAJOR = 'Physics' AND GRADE_LEVEL = 1;


SELECT * FROM STUDENT
WHERE MAJOR = 'Physics' OR GRADE_LEVEL = 1;

SELECT * FROM STUDENT
WHERE  GRADE_LEVEL is null or GRADE_LEVEL <> 1;


select * from student order by enroll_date ;

select * from student order by 8, 1 desc;

define val = 'Khan';
define val2 = 1;
select * from student where last_name = '&val' order by &val2 desc;
--UNDEFINE val;
--UNDEFINE val2;
define val = 'Smith';
define val2 = 1;
