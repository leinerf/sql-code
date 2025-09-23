create table users (
    name text,
    age integer
);

drop table users;

create table unused_table (
    id integer,
    name text
);

select column_name, data_type, is_nullable, column_default
from information_schema.columns
where table_name = 'unused_table';

drop table unused_table;

select column_name, data_type, is_nullable, column_default
from information_schema.columns
where table_name = 'unused_table';