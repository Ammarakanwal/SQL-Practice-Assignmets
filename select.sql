SELECT * FROM parks_and_recreation.employee_demographics;
Select first_name,
last_name,
age,
(age+10)*5
from parks_and_recreation.employee_demographics;

select distinct first_name, gender
from parks_and_recreation.employee_demographics;