create table grades (
    id integer generated always as identity,
    student_id integer,
    course_name text,
    semester text,
    grade integer
);

insert into grades (student_id, course_name, semester, grade) values
(1, 'Math', '2023-Fall', 85),
(1, 'Science', '2023-Fall', 90),
(1, 'Math', '2024-Spring', 88),
(1, 'Science', '2024-Spring', 92),
(2, 'Math', '2023-Fall', 78),
(2, 'Science', '2023-Fall', 85),
(2, 'Math', '2024-Spring', 80);

select course_name, semester, round(avg(grade))
from grades
group by course_name, semester;

drop table grades;

create table olympic_medals (
    id integer generated always as identity,
    country text,
    year integer,
    category text,
    gold integer,
    silver integer,
    bronze integer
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
group by country, year
order by year, country asc;

drop table olympic_medals;