select
    cast(observed_at as date) as day,
    round(avg(temp_c), 1) as avg_temp,
    max(temp_c) as max_temp,
    min(temp_c) as min_temp
from {{ ref('stg_weather') }}
group by 1