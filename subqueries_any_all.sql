create table customers (
    id integer primary key generated always as identity,
    name text
);

create table orders (
    id integer primary key generated always as identity,
    customer_id integer,
    price integer
);

insert into customers (name) values
('Alice'),
('Bob'),
('Charlie'),
('David'),
('Eve'),
('Frank'),
('Grace'),
('Hank');

insert into orders (customer_id, price) values
(1, 50),
(2, 100),
(3, 150),
(4, 200),
(5, 250),
(6, 300),
(7, 70),
(8, 400);

select c.name
from customers c
where c.id = any (
    select o.customer_id
    from orders o
    where o.price < 100
)
order by c.name;

drop table orders;
drop table customers;