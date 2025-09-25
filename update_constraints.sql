create type status as enum ('Normal', 'VIP');

create table bank_accounts (
    id integer primary key generated always as identity,
    balance integer,
    name text,
    account_status status
);

insert into bank_accounts (balance, name, account_status) values
(8000, 'Alice', 'Normal'),
(9000, 'Bob', 'Normal'),
(12000, 'Charlie', 'Normal'),
(400000, 'David', 'VIP'),
(5000, 'Eve', 'Normal'),
(60000, 'Frank', 'VIP')
;

update bank_accounts
set balance = 0, name = 'Anonymous'
returning *;

drop table bank_accounts;