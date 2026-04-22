use parks_and_recreation;

with CTE_Example as 
(
select gender, SUM(salary), MIN(salary), MAX(salary), COUNT(salary), avg(salary)
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
)

select * from CTE_Example;
with CTE_Example2 as 
(
select dem.employee_id, dem.first_name, sal.salary,dem.last_name, dem.birth_date
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
where dem.birth_date >'1985-01-01'
order by sal.salary

)

select * from CTE_Example2;

