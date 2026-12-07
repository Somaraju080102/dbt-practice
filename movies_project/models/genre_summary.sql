select
    count(*) as total_movies,
    sum(case when movie_genres like '%Comedy%' then 1 else 0 end) as comedy,
    sum(case when movie_genres like '%Drama%'  then 1 else 0 end) as drama,
    sum(case when movie_genres like '%Action%' then 1 else 0 end) as action
from {{ ref('stg_movies') }}