SELECT name, per_pupil_expenditure, exemplary FROM districts AS d
JOIN expenditures AS e ON d.id = e.district_id
JOIN staff_evaluations AS s ON d.id = s.district_id
WHERE type LIKE 'Public School District'
AND per_pupil_expenditure > (SELECT AVG(per_pupil_expenditure) FROM expenditures)
AND exemplary > (SELECT AVG(exemplary) FROM staff_evaluations)
ORDER BY exemplary DESC, per_pupil_expenditure DESC;
