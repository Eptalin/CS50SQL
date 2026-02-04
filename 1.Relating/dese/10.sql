SELECT name, per_pupil_expenditure FROM districts JOIN expenditures
ON districts.id = district_id
WHERE type LIKE 'Public School District'
ORDER BY per_pupil_expenditure DESC
LIMIT 10;
