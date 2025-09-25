create table students (
    id integer primary key generated always as identity,
    name text,
    age integer
);

insert into students (name, age) values
    ('John Doe', 16),
    ('Jane Doe', 19),
    ('Alice Smith', 22),
    ('Bob Smith', 23),
    ('Alice Johnson', 26)
;

select * from students;

delete from students where age < 18;

select * from students;

drop table students;