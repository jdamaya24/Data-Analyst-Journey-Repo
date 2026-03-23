-- Unions

Select first_name, last_name
from employee_demographics
union all
Select first_name, last_name
from employee_demographics
;

Select first_name, last_name, 'old' as label
from employee_demographics
where age > 40 and gender = 'male'
union
Select first_name, last_name, 'old' as label
from employee_demographics
where age > 40 and gender = 'female'
union 
Select first_name, last_name, 'Highly paid employee' as label
from employee_salary
where salary > 70000
order by first_name, last_name
;