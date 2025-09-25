create table users (
    id integer primary key,
    name text
);

insert into users (id) values
    (1), (2), (3);

create table products (
    id integer primary key,
    name text
    stock integer default 0
);

insert into products (id, name) values
    (1, 'Apple'),
    (2, 'Banana'),
    (3, 'Orange')
;

select * from products;

drop table users;
drop table products;