create table students (
    id integer primary key,
    name text
);

insert into students (id, name) values
    (1, 'Alice'),
    (2, 'Bob'),
    (3, 'Charlie')
;

select * from students;

truncate table students;

select * from students;

drop table students;