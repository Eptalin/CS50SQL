SELECT name, SUM(H) AS "total hits"
FROM teams JOIN performances AS p ON teams.id = team_id
WHERE p.year = 2001
GROUP BY team_id
ORDER BY "total hits" DESC
LIMIT 5;

-- In 6.sql, write a SQL query to return the top 5 teams, sorted by the total number of hits by players in 2001.
--   Call the column representing total hits by players in 2001 “total hits”.
--   Sort by total hits, highest to lowest.
--   Your query should return two columns, one for the teams’ names and one for their total hits in 2001.
