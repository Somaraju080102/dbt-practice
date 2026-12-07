create schema if not exists raw_data;

drop table if exists raw_data.movies;

create table raw_data.movies (
    movie_id     int,
    movie_title  varchar(500),
    movie_genres varchar(500)
);

copy raw_data.movies
from 's3://movies-review-demo-bucket/movies.csv'
iam_role default
format as csv
ignoreheader 1
region 'us-east-1';

select * from raw_data.movies limit 10;