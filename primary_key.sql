create table users (
    id integer primary key,
    name text,
    age integer
);

drop table users;

create table users (
    id integer primary key,
    username text
);

create table videos (
    id integer primary key,
    title text,
    owner_id integer
);

select
    c.table_name,
    c.column_name,
    c.data_type,
    case
        when kcu.column_name is not null then 'yes'
        else 'no'
    end as is_primary_key
from
    information_schema.columns c
left join
    information_schema.key_column_usage kcu
    on c.table_name = kcu.table_name
    and c.column_name = kcu.column_name
left join
    information_schema.table_constraints tc
    on kcu.constraint_name = tc.constraint_name
    and tc.constraint_type = 'PRIMARY KEY'
where
    c.table_name in ('users', 'videos')
order by
    c.table_name,
    c.ordinal_position
;

drop table users;
drop table videos;