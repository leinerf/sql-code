create table users (
    id integer primary key,
    name text
);

create table employment_records (
    id integer primary key,
    employee_id integer references users(id),
    company_name text,
    job_title text
);

insert into users (id, name) values
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

insert into employment_records (id, employee_id, company_name, job_title) values
(100, 1, 'Google', 'Software Engineer'),
(300, 3, 'Microsoft', 'Data Scientist'),
(500, 4, 'Amazon', 'Product Manager');

select u.name, e.company_name, e.job_title
from users u
left join employment_records e on u.id = e.employee_id
order by e.company_name;

drop table employment_records;
drop table users;

create table humans (
    id integer primary key,
    name text
);

create table pets (
    id integer primary key,
    owner_id integer references humans(id),
    name text
);

insert into humans (id, name) values
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David'),
(5, 'Eve');

insert into pets (id, owner_id, name) values
(1, 1, 'Whiskers'),
(2, 2, 'Buddy'),
(3, 5, 'Max'),
(4, 5, 'Bella');

select humans.name as human_name, pets.name as pet_name
from humans left join pets
on humans.id = pets.owner_id
order by human_name, pet_name;

drop table pets;
drop table humans;
