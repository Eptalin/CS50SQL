SELECT first_name, last_name FROM players
    JOIN salaries ON players.id = player_id
ORDER BY salary DESC
LIMIT 1;

-- In 7.sql, write a SQL query to find the name of the player who’s been paid the highest salary, of all time, in Major League Baseball.
--   Your query should return a table with two columns, one for the player’s first name and one for their last name
