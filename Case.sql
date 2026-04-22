#Casestatement
select * 
from employee_demographics;


select first_name, 
last_name,age, 
case
	when age <= 30 then 'Young'
    when age between 31 and 50 then 'old'
end as age_bracket
from employee_demographics;

select * 
from employee_salary;
#<50000 = 5%
#>50000=7%
#finance = 10%
select first_name, last_name, salary,
Case
	when salary > 50000 then salary * 1.05
    when salary < 50000 then salary * 1.07
end as new_salary,
case
	when dept_id = 6 then salary * .10
end as Bonus
from employee_salary;