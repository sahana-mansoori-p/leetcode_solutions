-- Write your PostgreSQL query statement below
with cte as(
    select reports_to as employee_id,
    count(reports_to) as reports_count,
    round(avg(age)) as average_age
    from employees
    WHERE reports_to IS NOT NULL
    GROUP BY reports_to
)
select c.employee_id,
e.name,
c.reports_count,
c.average_age
from cte c
join employees e
on c.employee_id=e.employee_id
order by c.employee_id;