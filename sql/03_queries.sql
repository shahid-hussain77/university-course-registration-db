USE UniversityDB;

SELECT * FROM Student;

SELECT * FROM Course WHERE credit_hours = 3;

SELECT student_name, cgpa FROM Student ORDER BY cgpa DESC;

SELECT department_id, COUNT(*) AS total_students FROM Student GROUP BY department_id;

SELECT department_id, AVG(cgpa) AS avg_cgpa FROM Student GROUP BY department_id HAVING AVG(cgpa) > 3.0;

SELECT s.student_name, c.course_title, e.grade
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Course c ON sec.course_code = c.course_code;

SELECT c.course_title, i.instructor_name
FROM Section sec
JOIN Course c ON sec.course_code = c.course_code
JOIN Instructor i ON sec.instructor_id = i.instructor_id;

SELECT s.student_name, COUNT(e.enrollment_id) AS courses_enrolled
FROM Student s
LEFT JOIN Enrollment e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name;

SELECT course_code, COUNT(*) AS prereq_count FROM Prerequisite GROUP BY course_code;

SELECT student_name FROM Student WHERE cgpa > (SELECT AVG(cgpa) FROM Student);

SELECT c.course_title
FROM Course c
WHERE c.course_code IN (SELECT prereq_code FROM Prerequisite);

SELECT s.student_name, sec.semester, e.grade
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
WHERE e.status = 'completed' AND e.grade IN ('A', 'A-', 'A+');

SELECT department_id, MAX(cgpa) AS highest_cgpa FROM Student GROUP BY department_id;

SELECT s.student_name, SUM(c.credit_hours) AS total_credits
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Course c ON sec.course_code = c.course_code
WHERE e.status = 'completed'
GROUP BY s.student_id, s.student_name;

SELECT student_name FROM Student WHERE student_id NOT IN (SELECT student_id FROM Enrollment);

SELECT sec.section_id, c.course_title, COUNT(e.enrollment_id) AS enrolled_count, sec.capacity
FROM Section sec
JOIN Course c ON sec.course_code = c.course_code
LEFT JOIN Enrollment e ON sec.section_id = e.section_id
GROUP BY sec.section_id, c.course_title, sec.capacity;

SELECT s.student_name, g.semester_gpa, g.cumulative_gpa
FROM GPA_Audit g
JOIN Student s ON g.student_id = s.student_id
ORDER BY g.cumulative_gpa DESC;

SELECT course_code FROM Course
UNION
SELECT prereq_code FROM Prerequisite;