CREATE INDEX student_index ON enrollments (student_id);
CREATE INDEX course_index ON enrollments (course_id);

CREATE INDEX course_all_index ON courses (department, number, semester);
CREATE INDEX semester_index ON courses (semester);

CREATE INDEX satisfies_index ON satisfies (course_id);
