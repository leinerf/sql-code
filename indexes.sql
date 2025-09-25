-- indexes spped up retrieval on the column that has been indexed
create table pokemon (
    id integer primary key,
    name text,
    type_id integer
);

create index name_idx on pokemon(name);

select indexdef
from pg_indexes
where tablename = 'pokemon';

drop index name_idx;
drop table pokemon;