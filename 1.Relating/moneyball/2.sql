SELECT year, salary FROM salaries
WHERE player_id = (
    SELECT id FROM players
    WHERE first_name LIKE 'Cal'
    AND last_name LIKE 'Ripken'
)
ORDER BY year DESC;

-- In 2.sql, write a SQL query to find Cal Ripken Jr.’s salary history.
--   Sort by year in descending order.
--   Your query should return a table with two columns, one for year and one for salary.
