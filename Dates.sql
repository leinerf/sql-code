create table users (
    id integer primary key,
    birth_date date,
    preferred_notification_time time,
    last_login timestamp
);

insert into users (id, birth_date, preferred_notification_time, last_login)
values
    (1, '1990-01-01', '12:00:00', '2024-01-01 12:00:00')
;

create table events (
    id integer primary key,
    event_date date,
    event_time time,
    event_timestamp timestamp
);

insert into events (id, event_date, event_time, event_timestamp) values
    (1, '2000-01-01', '12:30:10', '2000-01-01 12:30:10')
;

select
    e.*,
    (select string_agg(column_name || ' ' || data_type, ', ')
    from information_schema.columns
    where table_name = 'events' ) as column_types
FROM
    events e
;

drop table users;
drop table events;