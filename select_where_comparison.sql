create table basketball_boxscore (
    game_id int primary key,
    away_team_points integer,
    home_team_points integer
);

insert into basketball_boxscore (game_id, away_team_points, home_team_points) values
    (1, 100, 95),
    (2, 105, 110),
    (3, 90, 92),
    (4, 110, 105),
    (5, 95, 98)
;

select game_id, away_team_points, home_team_points
from basketball_boxscore
where away_team_points > home_team_points
;