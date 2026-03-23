-- Triggers and Events

-- TRIGGERS
Select *
From employee_demographics;

Select *
From employee_salary;

DELIMITER $$
Create trigger employee_insert 
	After insert on employee_salary
    for each row 
Begin
	Insert into employee_demographics (employee_id, first_name, last_name)
    Values (New.employee_id, New.first_name, New.last_name);
End $$
Delimiter ;

Insert into employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
Values (13, 'Jean-Ralphio', 'Saperstein', 'Entertainment 720 CEO', 1000000, NULL);

-- EVENTS
Select *
From employee_demographics;

DELIMITER $$
Create event delete_retirees
On schedule every 30 second
Do
Begin
	DELETE
	From employee_demographics
    Where age>= 60;
End $$
DELIMITER ;

SHOW VARIABLES LIKE 'event%';