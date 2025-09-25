create type status as enum ('active', 'inactive', 'pening');

create table users (
    id integer primary key,
    name text,
    status status
);

insert into users (id, name, status) values
    (1, 'Alice', 'active'),
    (2, 'Bob', 'inactive'),
    (3, 'Charlie', 'pending')
;

insert into users (id, name, status) values
    (4, 'David', 'not active')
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

select
    ba.*,
    (
        select string_agg(column_name || ' ' || data_type, ', ')
        from information_schema.columns
        where table_name = 'bank_accounts'
    ) as column_types
from
    bank_accounts ba;

drop table users;
drop table bank_accounts;