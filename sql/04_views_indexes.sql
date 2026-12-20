USE UniversityDB;

CREATE VIEW vw_StudentEnrollment AS
SELECT s.student_id, s.student_name, c.course_code, c.course_title, sec.semester, e.grade, e.status
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Course c ON sec.course_code = c.course_code;

CREATE VIEW vw_DepartmentGPA AS
SELECT d.department_name, COUNT(s.student_id) AS total_students, AVG(s.cgpa) AS avg_cgpa
FROM Department d
LEFT JOIN Student s ON d.department_id = s.department_id
GROUP BY d.department_name;

CREATE INDEX idx_student_email ON Student(email);
CREATE INDEX idx_enrollment_student ON Enrollment(student_id);
CREATE INDEX idx_section_course ON Section(course_code);
