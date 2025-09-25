create table bank_accounts (
    id integer primary key generated always as identity,
    name text,
    balance integer,
    last_transaction_date date
);

insert into bank_accounts (name, balance, last_transaction_date) values
    ('Alice', 1000, '2023-11-30'),
    ('Bob', -100, '2023-12-31'),
    ('Charlie', 20000, '2024-01-03'),
    ('David', -500, '2024-01-04'),
    ('Eve', 1500, '2024-01-05')
;

delete from bank_accounts 
where balance < 0 and last_transaction_date < '2024-01-01'
returning id, name;

drop table bank_accounts;