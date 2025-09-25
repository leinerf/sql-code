create table coding_problems (
    id integer primary key generated always as identity,
    name text,
    difficulty text,
    description text
);

insert into coding_problems (name, difficulty, description) values
    ('Dynamic Array', 'Easy', 'Implement a dynamic array in C++'),
    ('Binary Serach Tree', 'Medium', 'Implement a binary search tree in C++'),
    ('Graph Traversal', 'Hard', 'Implement depth-first search and breadth-first search in C++')
;

select * from coding_problems;

drop table coding_problems;