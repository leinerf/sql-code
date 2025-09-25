create table schools (
    id integer primary key,
    name text
);

create table users (
    id integer primary key,
    school_id integer references schools(id)
);

insert into schools (id, name) values
    (1, 'MIT'),
    (2, 'Stanford')
;

insert into users (id, name, school_id) values
    (1, 'Alice', 1),
    (2, 'Bob', 2)
;

select * from users;
select * from schools;

delete from users;
delete from schools;

drop table users;
drop table schools;

create table classes (
    id integer primary key,
    name text
);

create table students (
    id integer primary key,
    name text
);

create table enrollments (
    id integer primary key,
    student_id integer references students(id),
    class_id integer references classes(id)
);

insert into classes (id, name) values (1, 'Math');
insert into students(id, name) values (1, 'Alice');
insert into enrollments (id, student_id, class_id) values (1,1,1);

select * from enrollments;
select * from classes;
select * from students;

delete from enrollments;
delete from classes;
delete from students;

select * from enrollments;
select * from classes;
select * from students;

drop table enrollments;
drop table classes;
drop table students;