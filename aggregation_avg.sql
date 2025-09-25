create table students (
    id integer generated always as identity,
    student_id integer not null,
    score integer
);

insert into students (student_id, score) values
    (1, 70),
    (2, Null),
    (3, 75),
    (4, 65)
;

select avg(score) as average_score from students;
select round(avg(score)) as average_score from students;

drop table students;

create table scores (
    id integer primary key generated always as identity,
    score integer,
    subject text
);

insert into scores (score, subject) values
    (72, 'math'),
    (88, 'math'),
    (68, 'math'),
    (80, 'science'),
    (90, 'science'),
    (60, 'history'),
    (90, 'history'),
    (85, 'history'),
    (100, 'history')
;

select round(avg(score))
from scores
where subject = 'math';

drop table scores;