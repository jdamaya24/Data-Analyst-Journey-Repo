-- Case statements

Select first_name, last_name, age,
case
	when age <= 30 then 'Young'
    when age between 31 and 50 then 'Old'
    when age >= 50 then "On Death's door"
end as Age_bracket
from employee_demographics;

-- Pay increase and bonus
-- < 50,000 = 5%
-- . 50,000 = 7%
-- Finance = 10%

Select first_name, last_name, salary,
case
	when salary <= 50000 then salary + (salary * 0.05)
    when salary > 50000 then salary + (salary * 0.07)
end as New_salary,
case
	when dept_id = 6 then salary * 0.10
end as Bonus
from employee_salary;


select *
From employee_salary;
select *
From parks_departments;