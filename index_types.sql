-- index types btree and hash indexes
-- btree better for range queries and equality
-- hash better for locate data
-- btree more common and default index method
create table users (
    id integer primary key,
    name text,
    email text
);

create index email_idx on users using hash (email);

select indexdef
from pg_indexes
where tablename = 'users';

drop index email_idx;
drop table users;