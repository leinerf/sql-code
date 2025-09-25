create sequence department_sequence start with 10 increment by 10;

create table departments (
    id integer primary key,
    name text
);

create table employees (
    id integer generated always as identity,
    name text not null,
    department_id integer
);

insert into departments (id, name) values
(nextval('department_sequence'), 'HR'),
(nextval('department_sequence'), 'Engineering'),
(nextval('department_sequence'), 'Marketing');

insert into employees (name, department_id) values
('Alice', 10),
('Bob', 20),
('Charlie', 40),
('David', 40),
('Eve', 20);

select e.name as employee_name, d.name as department_name
from employees e full join departments d
on e.department_id = d.id;

drop table employees;
drop table departments;
drop sequence department_sequence;

create table pokemon_types (
    id integer primary key,
    name text,
    weakness text
);

create table pokemon (
    id integer primary key,
    name text,
    type_id integer
);

INSERT INTO pokemon_types (id, name, weakness) VALUES
(1, 'Fire', 'Water'),
(2, 'Water', 'Grass'),
(3, 'Grass', 'Fire'),
(4, 'Electric', 'Ground');

INSERT INTO pokemon (id, name, type_id) VALUES
(4, 'Charmander', 1),
(7, 'Squirtle', 2),
(3, 'Bulbasaur', 3),
(147, 'Dratini', 6),
(65, 'Alakazam', 7);

select pt.name as type, p.name as pokemon, pt.weakness
from pokemon p full join pokemon_types pt
on p.type_id = pt.id
order by type;

drop table pokemon;
drop table pokemon_types;