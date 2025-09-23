create table employees (
    department_id integer,
    employee_id integer,
    name text,
    primary key (department_id)
);

create table orders (
    order_id integer,
    product_id integer,
    quantity integer,
    primary key (order_id, product_id)
);

select
    c.table_name,
    c.column_name,
    c.data_type,
    case
        when kcu.column_name is not null then
            case
                when count(*) over (partition by kcu.constraint_name) > 1 then 'yes (composite)'
                else 'yes'
            end
        else 'no'
    end as is_primary_key
from
    information_schema.columns c
left join
    information_schema.key_column_usage kcu
    on c.table_name = kcu.table_name
    and c.column_name = kcu.column_name
left join
    information_schema.table_constraints tc
    on kcu.constraint_name = tc.constraint_name
    and tc.constraint_type = 'PRIMARY KEY'
where
    c.table_name = 'orders'
order by
    c.ordinal_position;

drop table employees;
drop table orders;