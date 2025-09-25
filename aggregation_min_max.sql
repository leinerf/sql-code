create table products (
    id integer generated always as identity,
    name text,
    price integer
);

insert into products (name, price) values
    ('Product A', 100),
    ('Product B', Null),
    ('Product C', 300)
;

select min(price), max(price), count(*) from products;
drop table products;

create table scores (
    id integer primary key generated always as identity,
    score integer,
    region text
);

insert into scores (score, region) values
    (60, 'EU'),
    (88, 'EU'),
    (75, 'NA'),
    (95, 'NA'),
    (60, 'AS'),
    (75, 'EU'),
    (45, 'NA'),
    (100, 'EU')
;

select min(score) as min_score, max(score) as max_score, round(avg(score)) as avg_score
from scores
where region = 'EU';

drop table scores;