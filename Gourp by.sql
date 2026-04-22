# Group by / Order By
select * from employee_demographics;
select gender, avg(age) from employee_demographics
group by gender
;
#select occupation, first_name from employee_salary
##group by occupation
#;
SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;
SELECT gender, MIN(age), MAX(age), COUNT(age),AVG(age)
FROM employee_demographics
GROUP BY gender;