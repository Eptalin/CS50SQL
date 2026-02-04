SELECT name FROM districts JOIN expenditures
ON districts.id = district_id
WHERE pupils = (SELECT MIN(pupils) FROM expenditures);
