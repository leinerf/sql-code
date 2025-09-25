create table users (
    id integer primary key generated always as identity, 
    username text,
    email text
);

insert into users (username) values
    ('Alcie'),
    ('Bob'),
    (null),
    ('Charlie'),
    (Null)
;

select * from users order by id asc;

update users set username = 'anonymous' where username is null;
update users set email = 'new_email@example.com' where id = 1;
update users set username = 'anonymous' where username is null;

select * from users order by id asc;

drop table users;