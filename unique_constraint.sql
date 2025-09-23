create table users (
    email text unique not null,
    name text
);

select column_name, is_nullable, column_default
from information_schema.columns
where table_name = 'users';

drop table users;

create table students (
    id integer unique not null,
    name text not null,
    age integer not null
);

select
    column_name,
    is_nullable,
    column_default,
    case
        when column_name in (
            select column_name
            from information_schema.table_constraints tc
            join information_schema.constraint_column_usage ccu
                on tc.constraint_name = ccu.constraint_name
            where tc.table_name = 'students'
                and tc.constraint_type in ('UNIQUE')
        ) then 'yes'
        else 'no'
    end as is_unique
from
    information_schema.columns
where
    table_name = 'students';

drop table students;