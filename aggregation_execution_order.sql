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
where book_name like 'A%'
group by book_name
having sum(copies_sold) > 100
order by book_name
limit 1;

drop table book_sales;
drop type month;

create table olympic_medals (
    country text,
    year integer,
    category text,
    gold integer, 
    silver integer,
    bronze integer,
    primary key (country, year, category)
);

INSERT INTO olympic_medals (country, year, category, gold, silver, bronze) VALUES
    -- 2020 data
    ('USA', 2020, 'Athletics', 12, 15, 10),
    ('China', 2020, 'Athletics', 9, 11, 13),
    ('Japan', 2020, 'Athletics', 7, 9, 11),
    ('Australia', 2020, 'Athletics', 6, 8, 10),
    ('France', 2020, 'Athletics', 5, 7, 9),
    ('Italy', 2020, 'Athletics', 4, 6, 8),
    ('Canada', 2020, 'Athletics', 3, 5, 7),
    
    ('USA', 2020, 'Swimming', 16, 13, 11),
    ('China', 2020, 'Swimming', 10, 12, 9),
    ('Japan', 2020, 'Swimming', 8, 10, 12),
    ('Australia', 2020, 'Swimming', 11, 9, 7),
    ('France', 2020, 'Swimming', 6, 8, 10),
    ('Italy', 2020, 'Swimming', 5, 7, 9),
    ('Canada', 2020, 'Swimming', 4, 6, 8),
    
    ('USA', 2020, 'Gymnastics', 8, 6, 7),
    ('China', 2020, 'Gymnastics', 7, 9, 5),
    ('Japan', 2020, 'Gymnastics', 5, 7, 9),
    ('Australia', 2020, 'Gymnastics', 4, 6, 8),
    ('France', 2020, 'Gymnastics', 3, 5, 7),
    ('Italy', 2020, 'Gymnastics', 2, 4, 6),
    ('Canada', 2020, 'Gymnastics', 1, 3, 5),
    
    -- 2021 data
    ('USA', 2021, 'Athletics', 14, 16, 12),
    ('China', 2021, 'Athletics', 11, 13, 15),
    ('Japan', 2021, 'Athletics', 9, 11, 13),
    ('Australia', 2021, 'Athletics', 8, 10, 12),
    ('France', 2021, 'Athletics', 7, 9, 11),
    ('Italy', 2021, 'Athletics', 6, 8, 10),
    ('Canada', 2021, 'Athletics', 5, 7, 9),
    
    ('USA', 2021, 'Swimming', 18, 15, 13),
    ('China', 2021, 'Swimming', 12, 14, 11),
    ('Japan', 2021, 'Swimming', 10, 12, 14),
    ('Australia', 2021, 'Swimming', 13, 11, 9),
    ('France', 2021, 'Swimming', 8, 10, 12),
    ('Italy', 2021, 'Swimming', 7, 9, 11),
    ('Canada', 2021, 'Swimming', 6, 8, 10),
    
    ('USA', 2021, 'Gymnastics', 10, 8, 9),
    ('China', 2021, 'Gymnastics', 9, 11, 7),
    ('Japan', 2021, 'Gymnastics', 7, 9, 11),
    ('Australia', 2021, 'Gymnastics', 6, 8, 10),
    ('France', 2021, 'Gymnastics', 5, 7, 9),
    ('Italy', 2021, 'Gymnastics', 4, 6, 8),
    ('Canada', 2021, 'Gymnastics', 3, 5, 7);

select country, year, sum(gold + silver + bronze) as total_medals
from olympic_medals
where category != 'Gymnastics'
group by country, year
having sum(gold + silver + bronze) > 20
order by total_medals desc
limit 5;

drop table olympic_medals;