create table users (
    id integer primary key,
    name text
);

create table videos (
    id integer primary key,
    title text,
    owner_id integer references users(id)
);

insert into users (id, name)
values 
    (1, 'Alice'),
    (2, 'Bob')
;

insert into videos (id, title, owner_id)
values
    (10, 'video 1', 1),
    (20, 'video 2', 2),
    (30, 'video 3', 2)
;

select * from users;
select * from videos;

drop table videos;
drop table users;

create table departments (
    id integer primary key,
    name text
);

create table employees (
    id integer primary key,
    name text,
    department_id integer references departments (id)
);

select
    c.table_name,
    c.column_name,
    c.data_type,
    case
        when pk.column_name is not null then 'yes'
        else 'no'
    end as is_primary_key,
    case
        when fk.column_name is not null then
            'YES (References ' || fk.foreign_table_name || '.' || fk.foreign_column_name || ')'
        else 'NO'
    end as is_foreign_key
from
    information_schema.columns c
left join (
    select kcu.table_name, kcu.column_name
    from information_schema.key_column_usage kcu
    join information_schema.table_constraints tc
        on kcu.constraint_name = tc.constraint_name
    where tc.constraint_type = 'PRIMARY KEY'    
) pk on c.table_name = pk.table_name and c.column_name = pk.column_name
left join (
    select
        kcu.table_name,
        kcu.column_name,
        ccu.table_name as foreign_table_name,
        ccu.column_name as foreign_column_name
    from information_schema.key_column_usage kcu
    join information_schema.referential_constraints rc
        on kcu.constraint_name = rc.constraint_name
    join information_schema.constraint_column_usage ccu
        on rc.unique_constraint_name = ccu.constraint_name
) fk on c.table_name = fk.table_name and c.column_name = fk.column_name
where
    c.table_name in ('department', 'employees')
order by
    c.table_name,
    c.ordinal_position
;

insert into employees (id, name)
values
    (1, 'fren')
;


select * from employees;

drop table employees;
drop table departments;