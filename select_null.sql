create table comments (
    id int primary key,
    author text,
    body text
);

insert into comments (id, author, body) values
    (1, 'NeetCode', 'This problem should be marked as easy.. haha'),
    (2, 'Lee', 'This problem is too hard for an easy tag'),
    (3, Null, 'This is a test comment'),
    (4, 'John', 'This is another test comment'),
    (5, Null, 'This is a test comment with NULL author')
;

select * from comments where author is not null;

drop table comments;