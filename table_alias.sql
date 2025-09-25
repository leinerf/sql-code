create table students (
    id integer primary key,
    name text
);

create table course_registrations (
    id integer primary key,
    student_id integer references students(id),
    course_name text
);

insert into students (id, name) values
(1, 'Adam Smith'),
(2, 'Thomas Jefferson'),
(3, 'John Adams'),
(4, 'James Madison');

insert into course_registrations (id, student_id, course_name) values
(1, 1, 'Math'),
(2, 1, 'Science'),
(3, 2, 'Math'),
(4, 2, 'History'),
(5, 3, 'Science'),
(6, 3, 'Math'),
(7, 4, 'History'),
(8, 4, 'Math');

select s.name, c.course_name
from students as s inner join course_registrations as c
on s.id = c.student_id;

drop table course_registrations;
drop table students;

create table users (
    id integer primary key,
    name text,
    email text
);

create table employment_records (
    id integer primary key,
    user_id integer references users(id),
    company_name text,
    job_title text
);

insert into users (id, name, email) values
(1, 'Alice', 'alice@gmail.com'),
(2, 'Bob', 'bob@gmail.com'),
(3, 'Charlie', 'charlie@gmail.com');

insert into employment_records (id, user_id, company_name, job_title) values
(100, 1, 'Google', 'Software Engineer'),
(300, 2, 'Microsoft', 'data Scientist'),
(500, 3, 'Amazon', 'Product Manager');

select name, email, company_name, job_title
from users inner join employment_records
on users.id = user_id
order by company_name asc;

drop table employment_records;
drop table users;