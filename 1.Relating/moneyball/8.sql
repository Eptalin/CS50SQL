SELECT salary FROM salaries AS s
    JOIN performances AS p ON s.player_id = p.player_id
WHERE s.year = 2001
ORDER BY HR DESC
LIMIT 1;

-- In 8.sql, write a SQL query to find the 2001 salary of the player who hit the most home runs in 2001.
--   Your query should return a table with one column, the salary of the player.
