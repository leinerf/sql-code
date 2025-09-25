create table pokemon (
    id integer primary key,
    name text
);

create index name_idx on pokemon (name);

select *
from pg_indexes
where tablename = 'pokemon';

drop index name_idx;
drop table pokemon;