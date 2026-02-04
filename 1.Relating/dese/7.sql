SELECT name FROM schools WHERE district_id = (
    SELECT id from districts WHERE name LIKE 'Cambridge'
);
