create table coding_problems (
    id integer primary key generated always as identity,
    name text,
    difficulty text,
    description text
);

insert into coding_problems ( name, difficulty) values
    ('Dynamic Array', 'Easy'),
    ('Binary Search Tree', 'Medium'),
    ('Graph Traversal', 'Hard')
;

select id, name, difficulty from coding_problems;

create table comments (
    id integer primary key generated always as identity,
    author text,
    body text,
    posted_at timestamp default CURRENT_TIMESTAMP
);

insert into comments (author, body) values
    ('NeetCode', 'This problem should be marked as easy.. haha'),
    ('Lee', 'This problem is too hard for an easy tag')
;

select author as comment_author, body as comment_body from comments;

drop table coding_problems;
drop table comments;