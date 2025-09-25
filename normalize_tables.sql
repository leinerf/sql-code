-- tables that carry too much info and can be split for clarity 
create table users_product_order (
    user_id integer,
    name text,
    product_id integer,
    product_name text,
    order_id integer,
    primary key (user_id, product_id, order_id)
);

insert into users_product_order (user_id, name, product_id, product_name, order_id) values
(1, 'John', 1, 'Laptop', 101),
(2, 'Jane', 2, 'Phone', 102),
(1, 'John', 3, 'Monitor', 103),
(2, 'Jane', 3, 'Monitor', 104);

-- can separate info to users, products, and order ids
select * from users_product_order;

drop table users_product_order;

create table users (
    id integer primary key generated always as identity,
    name text
);

create table products (
    id integer primary key generated always as identity,
    name text
);

create table orders (
    id integer primary key generated always as identity,
    user_id integer references users(id),
    product_id integer references products(id)
);

insert into users (name) values
('John'),
('Jane');

insert into products (name) values
('Laptop'),
('Phone'),
('Monitor');

insert into orders (user_id, product_id) values
(1, 1),
(2, 2),
(1, 3),
(2, 3);

select u.id as user_id, u.name as user_name, p.id as product_id, p.name as product_name, o.id as order_id
from users u
join orders o on u.id = o.user_id
join products p on o.product_id = p.id;


select
    c.table_name,
    c.column_name,
    c.data_type,
    ccu.table_name as references_table,
    ccu.column_name as references_column
from
    information_schema.columns c
left join
    information_schema.key_column_usage kcu
    on c.table_name = kcu.table_name
    and c.column_name = kcu.column_name
left join
    information_schema.table_constraints tc
    on kcu.constraint_name = tc.constraint_name
    and kcu.table_name = tc.table_name
    and tc.constraint_type = 'FOREIGN KEY'
left join
    information_schema.constraint_column_usage ccu
    on ccu.constraint_name = tc.constraint_name
where
    c.table_schema = 'public' and c.table_name in ('users', 'products', 'orders')
order by
    c.table_name, c.column_name;

drop table orders;
drop table products;
drop table users;