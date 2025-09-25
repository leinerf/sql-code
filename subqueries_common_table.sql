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
(6, 30),
(7, 70),
(8, 400);

with max_price as (
    select customer_id, max(price) as max_price
    from orders
    group by customer_id
    having max(price) < 100
)

select c.name
from customers c
join max_price mp 
on c.id = mp.customer_id
order by c.name;

drop table orders;
drop table customers;