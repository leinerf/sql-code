create table books (
    id integer generated always as identity,
    title text,
    author text
);

insert into books (title, author) values
('Book 1', 'Alice'),
('Book 2', 'Bob'),
('Book 3', 'Alice'),
('Book 4', 'Bob'),
('Book 5', 'Alice')
;
select author, count(*) from books group by author;

drop table books;

create table olympic_medals (
    country text,
    athlete_name text,
    gold integer,
    silver integer,
    bronze integer
);

insert into olympic_medals (country, athlete_name, gold, silver, bronze) values
('USA', 'John', 0, 1, 0),
('CAN', 'Jesse', 1, 0, 0),
('MEX', 'Juan', 0, 0, 1),
('BRA', 'Rafael', 0, 1, 0),
('USA', 'Jill', 0, 0, 1),
('USA', 'Jack', 1, 1, 1),
('UK', 'James', 0, 0, 2),
('CAN', 'Joseph', 1, 0, 1);

select country, sum(gold) as gold_medals, sum(silver) as silver_medals, sum(bronze) as bronze_medals
from olympic_medals
group by country
order by country asc;

drop table olympic_medals;