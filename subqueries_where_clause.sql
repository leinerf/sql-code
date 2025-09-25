create table sports (
    id integer primary key,
    name text,
    total_viewers integer
);

insert into sports (id, name, total_viewers) values
(1, 'Football', 1000000),
(2, 'Basketball', 2000000),
(3, 'Tennis', 500000),
(4, 'Baseball', 750000),
(5, 'Golf', 250000);

select name, total_viewers
from sports
where total_viewers < (
    select avg(total_viewers) from sports
)
order by total_viewers desc;

drop table sports;