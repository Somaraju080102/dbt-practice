select
    day,
    avg_temp,
    round(avg_temp - lag(avg_temp) over (order by day), 1) as change_vs_yesterday
from {{ ref('daily_temp') }}