select * from employee_demographics;
select * from employee_salary;
delimiter $$
create trigger employee_insert1
after insert on employee_salary
for each row

begin
	insert into employee_demographics(employee_id,First_name, Last_name)
    values (new.employee_id,new.First_name,new.last_name);
end $$
delimiter ;

insert into employee_salary(employee_id, first_name, last_name, occupation, salary, dept_id)
values(15, 'Hina', 'batool', 'Teacher', 1000000, null);