-- Stored Procedures

Select *
From employee_salary
Where salary >= 50000;



Create procedure large_salaries()
Select *
From employee_salary
Where salary >= 50000;

call large_salaries();

DELIMITER $$
Create procedure large_salaries3()
BEGIN
	Select *
	From employee_salary
	Where salary >= 50000;
	Select *
	From employee_salary
	Where salary >= 10000;
END $$
DELIMITER ;


call large_salaries3();

DELIMITER $$
Create procedure large_salaries4(p_employee_id int)
BEGIN
	Select salary
	From employee_salary
    where employee_id = p_employee_id;
END $$
DELIMITER ;

call large_salaries4(1);