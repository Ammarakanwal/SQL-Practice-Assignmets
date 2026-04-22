SELECT LENGTH('skyFall');

SELECT first_name, LENGTH(first_name) 
FROM employee_demographics;
SELECT trim('        skyfall    ');
SELECT ltrim('        skyfall    ');
SELECT rtrim('        skyfall    ');
SELECT first_name, left(first_name,4) 
FROM employee_demographics;
SELECT first_name, 
LEFT(first_name,4) ,
right(first_name,4)
FROM employee_demographics;
SELECT first_name, 
LEFT(first_name,4) ,
right(first_name,4),
substring(first_name,3,2),
birth_date,
substring(birth_date,6,2) as birth_month
FROM employee_demographics;


SELECT first_name, replace(first_name,'a','z')
FROM employee_demographics;

SELECT LOCATE('x','Alexander');
SELECT first_name, locate('AN',first_name)
FROM employee_demographics;
SELECT first_name, last_name,
concat(first_name,' ',last_name) as full_name
FROM employee_demographics;
select first_name, right(first_name, 3) as right_alh, left(first_name, 4) as left_alph 
from employee_demographics;
select replace(first_name,'e', 't') from employee_demographics;
select birth_date, SUBSTRING(birth_date,1,4) as birth_year from employee_demographics;
select locate('A' , 'Alexander');
select first_name, locate('a' , first_name) as locate from employee_demographics;
select concat('Alex', ' ','Freberg');
select first_name, last_name, concat(first_name, ' ', last_name) as full_name
from employee_demographics;