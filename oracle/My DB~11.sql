select * from students;
select * from departments;

select * from students s
   right join departments d on s.dept_id = d.dept_id;
   
select * from departments d
   left join students s on d.dept_id = s.dept_id   ;

select * from departments d
   right join students s on d.dept_id = s.dept_id;
    
