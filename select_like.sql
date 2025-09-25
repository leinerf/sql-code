create table comments (
    id integer generated always as identity,
    author text not null,
    body text not null
);

insert into comments (author, body) values
    ('NeetCode', 'My first comment'),
    ('Lee', 'Another comment'),
    ('NeetCode', 'My second comment'),
    ('NY', 'This is another comment')
;

-- grabs comments that starts with n
select * from comments where author like 'N%';
-- grabs comments that start with n and has atleast 3 characters
select * from comments where author like 'N__%';

drop table comments;

create table cities (
    id integer primary key,
    name varchar(255),
    country varchar(255)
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
    (12, 'Los Angeles', 'USA'),
    (13, 'New Orleans', 'USA')
;

select name from cities where name like '%ai%';

drop table cities;