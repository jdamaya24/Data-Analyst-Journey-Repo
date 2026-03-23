-- WHERE Clause
# El where se utiliza para decir "Mostrame donde haya ____ cosa" 
Select *
FROM employee_salary
WHERE salary < 50000
;

select *
from employee_demographics
where gender > '1985-01-01'
;

-- AND OR NOT -- Logical Operators
# Operadores logicos de ley
select *
from employee_demographics
where (first_name = 'Leslie' AND age = 44) OR age > 55
;

-- LIKE Statement
-- % and _
# El "LIKE" es para decir "Buscame algo donde se PAREZCA a ___"; el "%" y el "__" se utilizan para buscar con el "like"
select *
from employee_demographics
where birth_date LIKE '1989%'
;