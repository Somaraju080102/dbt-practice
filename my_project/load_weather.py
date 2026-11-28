import requests, pandas as pd, duckdb

# Change latitude/longitude to any city you like
url = ("https://api.open-meteo.com/v1/forecast"
       "?latitude=28.61&longitude=77.21&hourly=temperature_2m&past_days=7")

r = requests.get(url).json()
df = pd.DataFrame({
    "time": r["hourly"]["time"],
    "temp_c": r["hourly"]["temperature_2m"],
})

con = duckdb.connect("dev.duckdb")
con.sql("create schema if not exists raw")
con.sql("create or replace table raw.weather as select * from df")
print(con.sql("select count(*) as rows_loaded from raw.weather"))
con.close()