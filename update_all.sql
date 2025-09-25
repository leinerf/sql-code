create table users (
    id integer primary key generated always as identity,
    username text,
    email text,
    last_login timestamp
);

insert into users (email) values
    ('foo1@email.com'),
    ('foo2@email.com'),
    ('foo3@email.com'),
    ('foo4@email.com')
;

insert into users (username) values
    ('foo1'),
    ('foo2'),
    ('foo3'),
    ('foo4')
;

select * from users;
update users set username = 'anonymous';
select * from users;
update users
set username = 'anonymous', email = 'unavailable', last_login = current_timestamp;
select * from users;
drop table users;

create table students (
    id integer primary key,
    name text,
    age integer
);

insert into students (id, name, age) values
    (1, 'Alice', 20),
    (2, 'Bob', Null),
    (3, 'Charlie', 30)
;

update students set age = null;

select * from students;

drop table students;