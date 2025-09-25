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
from employment_records e
right join users u on u.id = e.employee_id
order by e.company_name;

drop table employment_records;
drop table users;

create table pokemon_types (
    id integer primary key,
    name text,
    weakness text
);

create table pokemon (
    id integer primary key,
    name text,
    type_id integer references pokemon_types(id)
);

insert into pokemon_types (id, name, weakness) values
(1, 'Fire', 'Water'),
(2, 'Water', 'Grass'),
(3, 'Grass', 'Fire'),
(4, 'Electric', 'Ground');

insert into pokemon (id, name, type_id) values
(4, 'Charmander', 1),
(7, 'Squirtle', 2),
(3, 'Bulbasaur', 3);

select pokemon_types.name as type, pokemon.name as pokemon, pokemon_types.weakness
from pokemon right join pokemon_types
on pokemon_types.id = pokemon.type_id
order by type;

drop table pokemon;
drop table pokemon_types;