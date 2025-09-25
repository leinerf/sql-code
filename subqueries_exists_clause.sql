create table users (
    id integer primary key,
    name text
);

create table posts (
    id integer primary key,
    user_id integer,
    title text,
    content text
);

insert into users (id, name) values
(1, 'John Doe'),
(2, 'Jane Doe'),
(3, 'Jim Beam'),
(4, 'John Smith');

insert into posts (id, user_id, title, content) values
(1, 1, 'My First Post', 'This is the content of my first post'),
(2, 1, 'My Second Post', 'This is the content of my second post'),
(3, 2, 'Janes Post', 'This is the content of my post. My name is Jane Doe');

select name
from users
where not exists (
    select * 
    from posts 
    where user_id = users.id
)
order by name;

drop table posts;
drop table users;