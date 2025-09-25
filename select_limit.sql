create table cities (
    id integer primary key,
    name text,
    country text,
    population integer
);

insert into cities (id, name, country, population) values
(1, 'Tokyo', 'Japan', 37400068),
(2, 'London', 'England', 8982000),
(3, 'Paris', 'France', 2141000),
(4, 'New York', 'USA', 8419000),
(5, 'New Delhi', 'India', 19640000),
(6, 'Shanghai', 'China', 25700000),
(7, 'Sao Paulo', 'Brazil', 12330000),
(8, 'Mexico City', 'Mexico', 8918000),
(9, 'Cairo', 'Egypt', 20010000),
(10, 'Mumbai', 'India', 20660000),
(11, 'Beijing', 'China', 21540000),
(12, 'Los Angeles', 'USA', 3971000),
(13, 'Chicago', 'USA', 2716000),
(14, 'Manila', 'Philippines', 13160000),
(15, 'Moscow', 'Russia', 12610000),
(16, 'Istanbul', 'Turkey', 15580000),
(17, 'Kolkata', 'India', 14780000),
(18, 'Bangkok', 'Thailand', 8305000),
(19, 'Jakarta', 'Indonesia', 10560000),
(20, 'Lahore', 'Pakistan', 11120000),
(21, 'Chengdu', 'China', 14040000);

select name from cities where population > 1000000 order by population desc limit 5;

create table flights (
    id integer primary key,
    origin text,
    destination text,
    price int
);

insert into flights (id, origin, destination, price) values
    (1, 'London', 'Paris', 100),
    (2, 'Paris', 'London', 150),
    (3, 'Berlin', 'London', 200),
    (4, 'Lodon', 'Berlin', 120),
    (5, 'Paris', 'Berlin', 110),
    (6, 'Berlin', 'Paris', 130),
    (7, 'London', 'Paris', 90),
    (8, 'Paris', 'London', 140),
    (9, 'Berling', 'London', 180),
    (10, 'London', 'Paris', 115),
    (11, 'London', 'Paris', 105),
    (12, 'Paris', 'London', 210),
    (13, 'Berlin', 'London', 210),
    (14, 'London', 'Paris', 125),
    (15, 'Paris', 'Berlin', 115)
;

select * from flights where origin = 'London' and destination = 'Paris' order by price asc limit 2;

drop table flights;
drop table cities;