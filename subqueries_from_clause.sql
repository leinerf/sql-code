create table employees (
    id integer primary key generated always as identity,
    name text,
    salary integer,
    department text
);

insert into employees (name, salary, department) values
('Alice', 50000, 'marketing'),
('Bob', 60000, 'marketing'),
('Charlie', 55000, 'marketing'),
('David', 65000, 'marketing'),
('Eve', 70000, 'finance'),
('Frank', 52000, 'finance'),
('Grace', 58000, 'finance'),
('Hank', 62000, 'finance');

select e.name, e.salary 
from employees e
join (
    select round(avg(salary)) as avg_salary
    from employees
    where department = 'finance'
) as avg
on e.salary > avg_salary;

select e.name, e.salary
from employees e
join (
    select round(avg(salary)) as avg_salary
    from employees
    where department = 'marketing'
) as avg
on e.salary < avg.avg_salary
order by salary;

drop table employees;