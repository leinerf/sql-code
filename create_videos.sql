create table users (
    name text default 'anonymous',
    email text,
    age integer default 18
);

create table videos (
    id integer,
    name text default 'Untitled',
    is_published boolean default false
);

insert into videos (id, name, is_published)
values
    (1, 'My Video', true),
    (2, 'Another Video', false)
;

insert into videos (id)
values
    (3),
    (4)
;

insert into videos (name)
values
    ('Video with no ID')
;

select * from videos;

drop table videos;
drop table users;