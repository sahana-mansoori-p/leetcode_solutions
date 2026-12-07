-- Write your PostgreSQL query statement below
select u.name ,sum(coalesce(r.distance,0)) as travelled_distance
from users u 
left join rides r
on u.id=r.user_id
group by u.name,u.id
order by sum(coalesce(r.distance,0)) desc, u.name;