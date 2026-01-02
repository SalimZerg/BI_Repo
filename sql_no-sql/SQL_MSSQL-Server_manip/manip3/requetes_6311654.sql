use rh2
go


-- a.	
select first_name + ' ' +last_name as 'Nom complet' , salary 
from employees where salary between 2500 and 7000 and department_id = 3
order by 'Nom complet' asc ;

-- b.	
select first_name , last_name , job_title , 'Nouveau salaire' =  salary * 1.05
from employees e, jobs j where e.job_id = j.job_id and salary * 1.05 > 10000 ;

-- c.	
select first_name , last_name , department_name , job_title ,  salary
from employees e, departments d , jobs j 
where e.department_id = d.department_id and e.job_id = j.job_id 
and job_title NOT IN ('programmer','shipping clerk') and salary > 4800
order by department_name , salary desc;

-- d.	
select first_name , last_name ,hire_date 
from employees where year(hire_date) = year(getDate()) ;


-- e.
select last_name , first_name , job_title 
from employees e, departments d , jobs j , locations l 
where e.department_id = d.department_id and e.job_id = j.job_id	
and d.location_id = l.location_id and l.country_id = 'US' ;

-- f.	
select department_name , avg(salary) as dptAvgSalary from departments d, employees e 
where d.department_id = e.department_id 
group by department_name
having avg(salary) < 2000 ;


-- g.	
select region_name  , department_name ,  count(employee_id) as employeeNbr
from employees e , departments d,locations l,countries c, regions r
where e.department_id = d.department_id and  d.location_id = l.location_id and l.country_id = c.country_id and c.region_id = r.region_id 
group by region_name , department_name
having count(employee_id) < 15;

