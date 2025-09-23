create table users (
    name text
);

-- add a new column called 'age' of type 'integer' to the table
alter table users add column age integer;

-- modify the 'name' column to be called 'full_name' instead
alter table users rename column name to full_name;

-- remove / drop the 'name' column from table
alter table users drop column name;

select column_name, data_type, column_default
from information_schema.columns
where table_name = 'users'
order by column_name;

create table books (
    id integer,
    title text,
    author text
);

select column_name, data_type, column_default
from information_schema.columns
where table_name = 'books'
order by column_name;

alter table books add column published_year integer;
alter table books rename column id to isbn;
alter table books drop column author;

select column_name, data_type, column_default
from information_schema.columns
where table_name = 'books'
order by column_name;

drop table books;
drop table users;