-- Write your PostgreSQL query statement below
(select u.name as results 
from movierating m
join users u
on m.user_id=u.user_id
group by u.name
order by count(m.user_id) desc,u.name limit 1)
union all
(
    SELECT
        movies.title AS results
    FROM movierating
    LEFT JOIN movies ON movies.movie_id = movierating.movie_id
    WHERE created_at >= '2020-02-01'
      AND created_at <  '2020-03-01'
    GROUP BY
        movies.title
    ORDER BY
        AVG(movierating.rating) DESC, movies.title
    LIMIT 1
)
;

