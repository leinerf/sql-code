create table employees (
    id integer primary key,
    name text,
    department text,
    salary integer
);

insert into employees (id, name, department, salary) values
(1, 'Frank', 'Engineering', 120000),
(2, 'Bob', 'Marketing', 90000),
(3, 'Charlie', 'Engineering', 110000),
(4, 'David', 'Sales', 80000),
(5, 'Eve', 'Finance', 100000),
(6, 'Alice', 'Engineering', 130000);
(7, 'Jennifer', 'Marketing', 40000);
(8, 'Bryce', 'Finance', 30000);

select name, salary
from employees
where salary > 100000;

select name, salary,
    case
        when salary > 100000 then 'High Salary'
        when salary > 60000 and salary <= 100000 then 'Mid Salary'
        else 'Low Salary'
    end as salary_level
from employees;

select name,
    case
        when department = 'Engineering' then 'yes'
        else 'no'
    end as is_engineering
from employees
order by name;

drop table employees;