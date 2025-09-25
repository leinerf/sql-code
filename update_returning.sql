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

update users 
set username = 'anonymous' 
where username is null 
returning id, username;

drop table users;

create table bank_accounts (
    id integer primary key generated always as identity,
    balance integer,
    name text,
    status text
);

insert into bank_accounts (balance, name) values
    (8000, 'Alice'),
    (9000, 'Bob'),
    (12000, 'Charlie'),
    (40000, 'David'),
    (5000, 'Eve'),
    (60000, 'Frank')
;

update bank_accounts
set status = 'VIP'
where balance > 10000 and balance < 100000
returning id, balance, status;

select * from bank_accounts where status = 'VIP';

drop table bank_accounts;