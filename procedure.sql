use parks_and_recreation ;
create procedure larg_sal()
select * from employee_salary
where salary>= 50000;
call larg_sal();

delimiter $$
create procedure larg_sal_2()
begin 
	
	select * from employee_salary
	where salary>= 50000;
    select * from employee_salary
	where salary>= 10000;
end $$
delimiter ;
call larg_sal_2();
delimiter $$
create procedure larg_sal_3(emp_id int)
begin
	select salary from employee_salary
	where salary >= 50000 and employee_id=emp_id
    ;
end $$
delimiter ;
call larg_sal_3(1);