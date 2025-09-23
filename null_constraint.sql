create table users (
    name text not null,
    age integer
);

create table users (
    name text not null default 'anonymous',
    age integer default 0 not null
);

select column_name, data_type, is_nullable, column_default
from information_schema.columns
where table_name = 'users';

drop table users;

create table products (
    name text not null default 'unknown',
    price integer not null,
    quantity integer default 0
);

select column_name, data_type, is_nullable, column_default
from information_schema.columns
where table_name = 'products';

drop table products;