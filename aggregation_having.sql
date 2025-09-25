create type month as enum(
    'January', 
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
);


create table book_sales (
    id integer generated always as identity,
    book_id integer,
    book_name text,
    copies_sold integer,
    month month
);

insert into book_sales (book_id, book_name, copies_sold, month) values
(1, 'Harry Potter', 100, 'January'),
(2, 'Percy Jackson', 150, 'January'),
(1, 'Harry Potter', 150, 'February'),
(2, 'Percy Jackson', 50, 'February'),
(1, 'Harry Potter', 250, 'March'),
(2, 'Percy Jackson', 150, 'March');

select book_name
from book_sales
group by book_name
having sum(copies_sold) > 500;

drop table book_sales;
drop type month;

create table olympic_medals (
    country text,
    year integer,
    total_medals integer
);

INSERT INTO olympic_medals (country, year, total_medals) VALUES
    ('USA', 2021, 22),
    ('China', 2021, 38),
    ('UK', 2021, 77),
    ('Russia', 2021, 20),
    ('USA', 2022, 20),
    ('China', 2022, 68),
    ('UK', 2022, 24),
    ('Russia', 2022, 16),
    ('USA', 2023, 29),
    ('China', 2023, 49),
    ('UK', 2023, 20),
    ('Russia', 2023, 14);

select country
from olympic_medals
group by country
having sum(total_medals) > 100
order by country desc;

drop table olympic_medals;