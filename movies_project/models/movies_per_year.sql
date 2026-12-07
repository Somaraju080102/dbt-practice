select
    release_year,
    count(*) as movies
from {{ ref('stg_movies') }}
where release_year is not null
group by 1