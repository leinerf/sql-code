create table cities (
    name text,
    population integer,
    country text,
    is_capital boolean,
    founded_date date
);

insert into cities (name, population, country, is_capital, founded_date)
values 
    ('New York', 8175133, 'United States', false, '1624-01-01'),
    ('Beijing', 21516000, 'China', false, '1045-01-01'),
    ('Paris', 2243833, 'France', true, '0259-01-01'),
    ('London', 8136000, 'United Kingdom', true, '0043-01-01'),
    ('New Delhi', 14200467, 'India', true, '1911-01-01'),
    ('Mexico City', 8851080, 'Mexico', true, '1325-01-01'),
    ('Sao Paulo', 11316149, 'Brazil', false, '1554-01-01'),
    ('Jakarta', 10075310, 'Indonesia', true, '1527-01-01'),
    ('Karachi', 14910352, 'Pakistan', false, '1729-01-01')
;

select * from cities;

drop table cities;