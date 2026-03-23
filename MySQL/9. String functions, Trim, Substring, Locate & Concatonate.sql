-- String Functions 

Select lenght('skyfall');

select first_name, length(first_name)
from employee_demographics
order by 2;

select upper('sky');
select lower('SKY');

select first_name, upper(first_name)
from employee_demographics;

select trim('                 sky              ');

-- Substring (lo mismo que el trim, pero mas sencillo)

select first_name, 
left(first_name, 4),
right(first_name, 4),
substring(first_name, 3, 2),
birth_date,
substring(birth_date, 6, 2) as birth_month
from employee_demographics;


Select first_name, replace(first_name, 'a', 'z')
from employee_demographics;

Select locate('x', 'Alexander');

Select first_name, last_name,
Concat(first_name, ' ', last_name) as full_name
from employee_demographics;
