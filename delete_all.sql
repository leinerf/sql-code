create table students (
    id integer primary key generated always as identity,
    name text,
    age integer
);

insert into students (name, age) values
    ('John Doe', 20),
    ('Jane Doe', 21),
    ('John Smith', 22),
    ('Jane Smith', 23)
;

select * from students;

delete from students;

select * from students;

drop table students;