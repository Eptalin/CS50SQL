SELECT schools.name, per_pupil_expenditure, graduated FROM schools
JOIN expenditures ON schools.district_id = expenditures.district_id
JOIN graduation_rates ON schools.id = school_id
ORDER BY per_pupil_expenditure DESC, schools.name;
