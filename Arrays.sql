create table users (
    id integer primary key,
    name text,
    course_list text[]
);

insert into users (id, name, course_list) values
    (1, 'Alice', ARRAY['Math', 'Science', 'History']),
    (2, 'Bob', array['Math', 'Science']),
    (3, 'Charlie', array['Math', 'History']),
    (4, 'David', array['Science', 'History'])
;

create table orders (
    id integer primary key,
    items text[],
    total_price integer
);

insert into orders (id, items, total_price) values
    (1, array['apple', 'banana'], 100),
    (2, array['orange', 'grape'], 200),
    (3, array['watermelon', 'pineapple'], 300)
;

select * from orders;

drop table users;
drop table orders;