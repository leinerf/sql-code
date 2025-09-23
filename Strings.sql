create table users (
    name varchar(255),
    email text,
    country_code char(2)
);

insert into users (name, email, country_code) values
    ('John Doe', 'john.doe@example.com', 'US');

create table operating_systems (
    id integer primary key,
    name varchar(255),
    version char(10),
    market_share numeric(5, 2)
);

insert into operating_systems (id, name, version, market_share) values
    (1, 'Windows', '10', 75.51),
    (2, 'macOS', '14.5', 20.12),
    (3, 'Linux', '5.10', 3.75),
    (4, 'Chrome OS', '113', 0.62)
;

select
    os.*,
    (
        select string_agg(column_name || ' ' || data_type || case when numeric_precision is not null then '(' || numeric_precision || ',' || numeric_scale || ')' else '' end, ', ')
        from information_schema.columns
        where table_name = 'operating_systems') as column_types
from
    operating_systems os;

drop table users;
drop table operating_systems;