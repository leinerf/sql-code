create table students (
    id integer primary key,
    name text
);

create table classes (
    id integer primary key,
    name text
);

-- this creates a many to many relationship using two references 
-- to two different tables with no unique constraints

create table student_classes (
    student_id integer references students(id),
    class_id integer references classes(id)
);

insert into students (id, name) values
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

insert into classes (id, name) values
(1, 'Math'),
(2, 'Science');

insert into student_classes (student_id, class_id) values
(1, 1),
(1, 2),
(2, 1),
(3, 2);

drop table student_classes;
drop table classes;
drop table students;

create table customers (
    id integer primary key,
    name text
);

create table products (
    id integer primary key,
    name text,
    price integer
);

create table orders (
    id integer primary key,
    customer_id integer references customers(id),
    product_id integer references products(id),
    order_date timestamp
);

-- Do not modify below this line --
SELECT 
    c.table_name,
    c.column_name, 
    c.data_type,
    CASE 
        WHEN pk.column_name IS NOT NULL THEN 'YES'
        ELSE 'NO'
    END AS is_primary_key,
    CASE 
        WHEN fk.column_name IS NOT NULL THEN 'YES'
        ELSE 'NO'
    END AS is_foreign_key,
    fk.foreign_table_name,
    fk.foreign_column_name
FROM 
    information_schema.columns c
LEFT JOIN (
    SELECT kcu.table_name, kcu.column_name
    FROM information_schema.key_column_usage kcu
    JOIN information_schema.table_constraints tc 
        ON kcu.constraint_name = tc.constraint_name
    WHERE tc.constraint_type = 'PRIMARY KEY'
) pk ON c.table_name = pk.table_name AND c.column_name = pk.column_name
LEFT JOIN (
    SELECT 
        kcu.table_name, 
        kcu.column_name, 
        ccu.table_name AS foreign_table_name,
        ccu.column_name AS foreign_column_name
    FROM information_schema.key_column_usage kcu
    JOIN information_schema.referential_constraints rc 
        ON kcu.constraint_name = rc.constraint_name
    JOIN information_schema.constraint_column_usage ccu 
        ON rc.unique_constraint_name = ccu.constraint_name
) fk ON c.table_name = fk.table_name AND c.column_name = fk.column_name
WHERE c.table_name IN ('customers', 'products', 'orders')
ORDER BY c.table_name, c.column_name;

drop table orders;
drop table products;
drop table customers;