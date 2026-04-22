select * from parks_and_recreation.employee_demographics
where gender = 'Female';
select * from parks_and_recreation.employee_demographics
where gender != 'Female';
select * from parks_and_recreation.employee_demographics
where birth_date >'1985-01-01' or not
gender= 'Male';
select * from employee_demographics;
select * from employee_demographics
where (first_name='Leslie' and age= 44) or
age>45;

#Like
#%

select * from employee_demographics
where first_name like 'jer%';
select * from employee_demographics
where first_name like '%er%';
select * from employee_demographics
where first_name like 'a%';
select * from employee_demographics
where first_name like 'a__';
select * from employee_demographics
where first_name like 'a___';
select * from employee_demographics
where first_name like 'a___%';
select * from employee_demographics
where birth_date like '1985%';