-- Write your PostgreSQL query statement below
with visit as(
    select id,visit_date,people,
    row_number() over (order by id)as row_num  
    from stadium
    where people>=100
),
difference as(
    select id,visit_date,people,id-row_num as diff
    from visit
)
select id, visit_date,people
from difference
where diff in (
    select diff
    from difference
    group by diff
    having count(*)>=3
)
order by id;