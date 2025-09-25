create table users (
    id integer primary key,
    name text,
    status text
);

insert into users (id, name, status) values
    (1, 'Alice', 'active'),
    (2, 'Bob', 'inactive'),
    (3, 'Charlie', 'pending')
;

create type account_type as enum ('checking', 'savings', 'cd', 'money_market');

create table bank_accounts (
    id integer primary key,
    account_type account_type,
    balance integer
);

insert into bank_accounts (id, account_type, balance) values
    (1, 'checking', 1000),
    (2, 'savings', 2000),
    (3, 'cd', 3000),
    (4, 'money_market', 4000)
;

select * from bank_accounts;

drop table users;
drop table bank_accounts;