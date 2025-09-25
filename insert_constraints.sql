create type status as enum ('active', 'inactive', 'pending');

create table users (
    id integer primary key,
    name text not null,
    age integer check (age >= 18),
    status status
);

insert into users (id, name, age, status) values
    (1, 'John Doe', 20, 'active'),
    (2, 'Jane Doe', 27, 'pending'),
    (3, 'John Smith', 28, 'active'),
    (4, 'Jane Smith', 30, 'inactive')
;

select * from users;

drop table users;
drop type status;