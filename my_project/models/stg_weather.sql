select
    cast(time as timestamp) as observed_at,
    temp_c
from {{ source('raw', 'weather') }}
where temp_c is not null