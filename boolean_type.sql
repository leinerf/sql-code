create table users (
    is_active boolean
);

insert into users (is_active) 
values
    (TRUE),
    (true),
    ('t'),
    ('y'),
    ('YES'),
    ('on'),
    ('1')
;

insert int users (is_active)
values
    (FALSE),
    (false),
    ('f'),
    ('N'),
    ('no'),
    ('OFF'),
    ('0')
;

select * from users; 

drop table users;

create table three_column_table (
    id integer primary key,
    is_active boolean,
    is_admin boolean
);

insert into three_column_table (id, is_active, is_admin)
values
    (1, TRUE, FALSE),
    (2, true, false),
    (3, 't', 'f'),
    (4, 'y', 'n'),
    (5, 'yes', 'no'),
    (6, 'on', 'off'),
    (7, '1', '0')
;

select * from three_column_table;

drop table three_column_table;