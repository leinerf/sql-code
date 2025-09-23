create table numbers_table (
    small_int_column smallint,
    int_column integer,
    big_int_column bigint,
    float_column float,
    double_column double precision,
    decimal_column decimal(10, 2),
    numeric_column numeric(10, 1)
);

insert into numbers_table (small_int_column, int_column, big_int_column, float_column, double_column, decimal_column, numeric_column)
values
    (1, 1, 1, 1.0, 1.0, 100.23, 100.2),
    (2, 2, 2, 2.0, 2.0, 200.23, 200.2),
    (3, 3, 3, 3.0, 3.0, 300.23, 300.2),
    (4, 4, 4, 4.0, 4.0, 12345678.91, 12345678.9),
    (5, 5, 5, 5.0, 5.0, 12345678.1, 123456789)
;

create table bank_accounts (
    id bigint primary key,
    balance numeric(20, 2),
    interest_rate numeric(5,2),
    number_of_owners smallint
);

insert into bank_accounts (id, balance, interest_rate, number_of_owners) values
    (1, 123451234512345123.45, 123.45, 1)
;

SELECT 
    ba.*,
    (SELECT STRING_AGG(column_name || ' ' || data_type || CASE WHEN numeric_precision IS NOT NULL THEN '(' || numeric_precision || ',' || numeric_scale || ')' ELSE '' END, ', ')
     FROM information_schema.columns 
     WHERE table_name = 'bank_accounts') AS column_types
FROM 
    bank_accounts ba;


drop table numbers_table;
drop table bank_accounts;