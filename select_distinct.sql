create table comments (
    id integer generated always as identity,
    author text,
    body text
);

insert into comments (author, body) values
    ('NeetCode', 'My first comment'),
    ('Lee', 'Another comment'),
    ('NeetCode', 'My second comment'),
    ('John', 'This is another comment')
;

select distinct author, body, id from comments;
drop table comments;

create table cities (
    id integer primary key,
    name text,
    country text
);

insert into cities (id, name, country) values
    (1, 'Tokyo', 'Japan'),
    (2, 'London', 'England'),
    (3, 'Paris', 'France'),
    (4, 'New York', 'USA'),
    (5, 'New Delhi', 'India'),
    (6, 'Shanghai', 'China'),
    (7, 'Sao Paulo', 'Brazil'),
    (8, 'Mexico City', 'Mexico'),
    (9, 'Cairo', 'Egypt'),
    (10, 'Mumbai', 'India'),
    (11, 'Beijing', 'China'),
    (12, 'Los Angeles', 'USA')
;

select distinct country, id, name from cities;

drop table cities;