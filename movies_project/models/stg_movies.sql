select
    movie_id,
    movie_title,
    case
        when right(movie_title, 1) = ')'
         and substring(movie_title, length(movie_title) - 4, 4) ~ '^[0-9]{4}$'
        then cast(substring(movie_title, length(movie_title) - 4, 4) as int)
    end as release_year,
    movie_genres
from {{ source('raw_data', 'movies') }}