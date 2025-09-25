create table likes (
    id integer generated always as identity,
    tweet_id integer not null, 
    liked_by_id integer not null
);

insert into likes (tweet_id, liked_by_id) values
    (1, 2),
    (1, 3),
    (1, 2),
    (3, 1),
    (4, 2)
;

select count(*) from likes where tweet_id = 1;

select count(distinct liked_by_id) from likes where tweet_id = 1;

drop table likes;

create table books (
    id integer primary key generated always as identity,
    title text,
    author text
);

INSERT INTO books (title, author) VALUES
    ('The Great Gatsby', 'F. Scott Fitzgerald'),
    ('To Kill a Mockingbird', 'Harper Lee'),
    ('Woolbur', 'Harper Lee'),
    ('1984', 'George Orwell'),
    ('Pride and Prejudice', 'Jane Austen'),
    ('The Catcher in the Rye', 'J.D. Salinger'),
    ('The Lord of the Rings', 'J.R.R. Tolkien'),
    ('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling'),
    ('Harry Potter and the Chamber of Secrets', 'J.K. Rowling'),
    ('The Shining', 'Stephen King'),
    ('The Da Vinci Code', 'Dan Brown'),
    ('The Alchemist', 'Paulo Coelho'),
    ('The Picture of Dorian Gray', 'Oscar Wilde')
;

select count(distinct author) as unique_authors
from books 
where length(author) < 12;

drop table books;