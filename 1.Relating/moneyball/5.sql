SELECT DISTINCT name
FROM teams AS t
    JOIN performances ON t.id = team_id
    JOIN players AS p ON player_id = p.id
WHERE first_name LIKE 'Satchel' AND last_name LIKE 'Paige';

-- In 5.sql, write a SQL query to find all teams that Satchel Paige played for.
--   Your query should return a table with a single column, one for the name of the teams.
