-- CTEs (Common table expressions)

-- With CTEs
with CTE_example (Gender, AVG_Sal, MAX_Sal, MIN_Sal, COUNT_Sal) as
(
select gender, avg(salary) as avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
)
select *
from CTE_example
;


-- Without CTEs
select avg(avg_sal)
from (select gender, avg(salary) as avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
) as example_subquery
;

--
select avg(avg_sal)
from CTE_example;

--
with CTE_example as
(
select gender, employee_id, birth_date
from employee_demographics
where birth_date > '1985-01-01'
),
cte_example2 as
(
select employee_id, salary
from employee_salary
where salary > 50000
)
select *
from CTE_example
join cte_example2
	on CTE_example.employee_id = cte_example2.employee_id
;
