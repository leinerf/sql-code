create table users (
    id UUID primary key default gen_random_uuid(),
    name text
);

insert into users (name) values
    ('Alex'),
    ('Jane'),
    ('Bob')
;

select * from users;

drop table users;