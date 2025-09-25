create table cart (
    product_id integer,
    customer_id integer,
    price integer,
    quantity integer
);

insert into cart (product_id, customer_id, price, quantity) values
    (1, 1, 70, 1),
    (2, 1, 20, 4),
    (3, 1, 30, 3),
    (2, 2, 20, 4),
    (3, 2, 30, 3)
;

select sum(quantity) as total_quantity from cart where customer_id = 1;
select sum(price * quantity) as total_price from cart where customer_id = 1;

drop table cart;

create table products (
    id integer primary key generated always as identity,
    name text,
    price integer
);

insert into products (name, price) values
    ('Apples', 5),
    ('Banana', 7),
    ('Gift card', 10),
    ('Laptop', 1000),
    ('Phone', 500),
    ('Pen', 2)
;

select sum(price) as total_discount_price from products where price <= 10;

drop table products;