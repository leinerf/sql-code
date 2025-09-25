create table users (
    user_id integer primary key,
    name text not null
);

create table orders (
    order_id integer primary key,
    user_id integer references users(user_id),
    total_price decimal(10, 2)
);

insert into users (user_id, name) values
    (1, 'John'),
    (2, 'Jane');

insert into orders (order_id, user_id, total_price) values
    (1, 1, 100.00),
    (2, 2, 200.00);

select * from users inner join orders on users.user_id = orders.user_id;

drop table orders;
drop table users;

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

select name, course_name
from students inner join course_registrations
on students.id = course_registrations.student_id
order by name asc;

drop table course_registrations;
drop table students;
