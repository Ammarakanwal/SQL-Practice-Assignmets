create temporary table temp_table
( first_name varchar(50),
last_name varchar(50),
fav_movie varchar(50)
);
select* from temp_table;
insert into temp_table
values('Ammara','Kanwal','harry potter');

create temporary table temp_tabble_sal
select * from employee_salary
where salary>= 50000;
select * from temp_tabble_sal;
