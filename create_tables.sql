-- tables and columns are how we store data in relational database
-- primitive datatype text(string), Integer, date, boolean
create table users (
    name text,
    age integer,
    join_date date
);

create table videos (
    id integer,
    name text,
    published boolean
);

-- print table information --
select table_name, column_name, data_type
from information_schema.columns
where table_name = 'videos';

drop table users;
drop table videos;