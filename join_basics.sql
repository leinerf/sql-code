create table users (
    user_id integer primary key,
    name text not null
);

create table orders (
    order_id integer primary key,
    user_id integer references users (user_id),
    total_price decimal(10, 2) not null
);

insert into users (user_id, name) values
(1, 'John'),
(2, 'Jane');

insert into orders (order_id, user_id, total_price) values
(1, 1, 100.00),
(2, 2, 200.00);

select users.user_id, name, order_id, total_price from users cross join orders where users.user_id = orders.user_id;

drop table orders;
drop table users;