-- Temporary Tables

create temporary table temp_table
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);


insert into temp_table
values('Alex', 'Freberg', 'Lord of the Rings: The Two Towers');

select *
from temp_table;



Select *
from employee_salary;

create temporary table salary_over_50k
select *
from employee_salary
where salary >= 50000;

select *
from salary_over_50k;