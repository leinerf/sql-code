create table bank_accounts (
    id integer primary key generated always as identity,
    owners text[],
    balance integer,
    open_date date
);

insert into bank_accounts (owners, balance, open_date) values
    (array['Alice', 'Bob', 'Charlie'], 1000, '2021-01-01'),
    (array['Jane', 'John'], 2000, '2021-01-02')
;

create table stocks (
    id integer primary key,
    name text,
    transaction_dates date[]
);

insert into stocks (id, name, transaction_dates) values
    (1, 'AAPL', array['2007-02-09', '2007-02-10','2007-02-11']::date[]),
    (2, 'GOOG', array['2004-12-15', '2004-12-16']::date[])
;

select * from stocks;

drop table bank_accounts;
drop table stocks;