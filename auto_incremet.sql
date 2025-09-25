create sequence example_id_seq start with 10 increment by 10;

create table example (
    id_0 integer primary key,
    id_1 serial,
    id_2 integer generated always as identity,
    id_3 integer default nextval('example_id_seq')
);

insert into example (id_0) values
    (1),
    (2),
    (3)
;

create sequence gov_id start with 1000 increment by 3;

create table gov_employee (
    id integer generated always as identity primary key,
    gov_id integer default nextval('gov_id'),
    name text
);

insert into gov_employee (name) values
    ('John Doe'),
    ('Jane Doe'),
    ('Jim Beam')
;

select * from gov_employee;

drop table example;
drop table gov_employee;