SELECT first_name, last_name, salary, HR, s.year FROM players AS pl
    JOIN salaries AS s ON pl.id = s.player_id
    JOIN performances AS p ON pl.id = p.player_id AND s.year = p.year
ORDER BY pl.id, s.year DESC, HR DESC, salary DESC;

-- In 9.sql, write a SQL query to detail each player’s name, their salary for each year they’ve been playing,
-- and their number of home runs for each year they’ve been playing. To be precise, the table should include:
--   All player’s first names
--   All player’s last names
--   All player’s salaries
--   All player’s home runs
--   The year in which the player was paid that salary and hit those home runs

--   Order the results, first and foremost, by player’s IDs (least to greatest).
--   Order rows about the same player by year, in descending order.
--   Consider a corner case: suppose a player has multiple salaries or performances for a given year.
--      Order them first by number of home runs, in descending order, followed by salary, in descending order.
--   Be careful to ensure that, for a single row, the salary’s year and the performance’s year match.
