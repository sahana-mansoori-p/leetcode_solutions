-- Write your PostgreSQL query statement below
with categories as (
    select 'Low Salary' as category
    union all
    select 'Average Salary'
    union all
    select 'High Salary'
),
cte as (
    select account_id,
           case
               when income < 20000 then 'Low Salary'
               when income > 50000 then 'High Salary'
               else 'Average Salary'
           end as category
    from accounts
)
select c.category,
       count(a.account_id) as accounts_count
from categories c
left join cte a
    on c.category = a.category
group by c.category;
