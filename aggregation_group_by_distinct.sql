create table products (
    id integer generated always as identity,
    product_id integer,
    product_name text,
    store_name text
);

insert into products (product_id, product_name, store_name) values
(1, 'Laptop', 'Amazon'),
(2, 'Phone', 'Best Buy'),
(3, 'Tablet', 'Walmart'),
(4, 'Laptop', 'Amazon'),
(5, 'Phone', 'Best Buy'),
(6, 'Tablet', 'Walmart'),
(7, 'Laptop', 'Amazon'),
(8, 'Washing Machine', 'Best Buy'),
(9, 'Laptop', 'Walmart'),
(10, 'Phone', 'Amazon');

select product_name, store_name
from products
group by product_name, store_name
order by product_name, store_name asc;

drop table products;
