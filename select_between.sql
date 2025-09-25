create table comments (
    id integer generated always as identity,
    author text not null,
    body text not null,
    posted_at date
);

insert into comments (author, body, posted_at) values
    ('NeetCode', 'My first comment', '2024-03-14'),
    ('Lee', 'Another comment', '2024-08-30'),
    ('NeetCode', 'My second comment', '2024-01-14'),
    ('NY', 'This is another comment', '2024-01-24')
;

select * from comments where id between 1 and 3;
select * from comments where posted_at between '2024-01-01' and '2024-01-31';

drop table comments;