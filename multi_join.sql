create table users (
    id integer primary key generated always as identity,
    name text
);

create table movies (
    id integer primary key generated always as identity,
    title text
);

create table ratings (
    id integer generated always as identity,
    user_id integer references users(id),
    movie_id integer references movies(id),
    rating integer not null
);

insert into users (name) values
    ('John'),
    ('Jane');

insert into movies (title) values
    ('The Matrix'),
    ('The Godfather'),
    ('The Dark Knight');

insert into ratings (user_id, movie_id, rating) values
    (1, 1, 4),
    (1, 2, 5),
    (2, 1, 3),
    (2, 3, 2);

select u.name, m.title, r.rating
from users u
join ratings r on u.id = r.user_id
join movies m on r.movie_id = m.id;

drop table ratings;
drop table users;
drop table movies;

create table teams (
    id integer primary key,
    name text not null
);

create table players (
    id integer primary key,
    name text not null,
    team_id integer references teams(id)
);

create table contracts (
    id integer primary key,
    player_id integer references players(id),
    salary integer
);

insert into teams (id, name) values
    (1, 'Lakers'),
    (2, 'Celtics'),
    (3, 'Bucks');

insert into players (id, name, team_id) values
    (1, 'LeBron James', 1),
    (2, 'Anthony Davis', 1),
    (3, 'Kobe Bryant', 1),
    (4, 'Magic Johnson', 1),
    (5, 'Larry Bird', 2),
    (6, 'Kevin Garnett', 2),
    (7, 'Paul Pierce', 2),
    (8, 'Giannis Antetokounmpo', 3),
    (9, 'Khris Middleton', 3),
    (10, 'Jrue Holiday', 3);

insert into contracts (id, player_id, salary) values
    (1, 1, 30000000),
    (2, 2, 25000000),
    (3, 3, 35000000),
    (4, 4, 15000000),
    (5, 5, 40000000),
    (6, 6, 19000000),
    (7, 7, 60000000),
    (8, 8, 27000000),
    (9, 9, 20000000),
    (10, 10, 25000000);

select players.name as player_name, teams.name as team_name, contracts.salary
from players
join teams on players.team_id = teams.id
join contracts on players.id = contracts.player_id
order by salary desc;

drop table contracts;
drop table players;
drop table teams;