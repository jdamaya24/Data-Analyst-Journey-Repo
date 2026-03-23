-- Group By

Select *
FROM employee_demographics
;

Select gender, avg(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
group by gender
;

-- ORDER BY
Select *
FROM employee_demographics
Order by gender, age desc 
;