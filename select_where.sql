create table athletes (
    id integer primary key generated always as identity,
    name text,
    sport text
);

insert into athletes (name, sport) values
    ('LeBron James', 'Basketball'),
    ('Serena Williams', 'Tennis'),
    ('Michael Jordan', 'Basketball'),
    ('Kobe Bryant', 'Basketball'),
    ('Cristiano Ronaldo', 'Soccer'),
    ('Lionel Messi', 'Soccer'),
    ('Tom Brady', 'Football'),
    ('Usain Bolt', 'Track and Field')
;

select name, sport from athletes where sport = 'Basketball';

drop table athletes;