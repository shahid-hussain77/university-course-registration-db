USE UniversityDB;

DELIMITER //

CREATE PROCEDURE sp_GetStudentTranscript(IN p_student_id INT)
BEGIN
    SELECT s.student_name, c.course_title, sec.semester, e.grade
    FROM Enrollment e
    JOIN Student s ON e.student_id = s.student_id
    JOIN Section sec ON e.section_id = sec.section_id
    JOIN Course c ON sec.course_code = c.course_code
    WHERE e.student_id = p_student_id;
END //

CREATE FUNCTION fn_GetTotalCredits(p_student_id INT) RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT IFNULL(SUM(c.credit_hours), 0) INTO total
    FROM Enrollment e
    JOIN Section sec ON e.section_id = sec.section_id
    JOIN Course c ON sec.course_code = c.course_code
    WHERE e.student_id = p_student_id AND e.status = 'completed';
    RETURN total;
END //

CREATE TRIGGER trg_AfterEnrollmentUpdate
AFTER UPDATE ON Enrollment
FOR EACH ROW
BEGIN
    IF NEW.status = 'completed' AND OLD.status <> 'completed' THEN
        INSERT INTO GPA_Audit (audit_id, student_id, semester, semester_gpa, cumulative_gpa, audit_date)
        VALUES (FLOOR(RAND() * 100000), NEW.student_id, 'Fall2026', 3.00, 3.00, CURRENT_DATE);
    END IF;
END //

DELIMITER ;

CALL sp_GetStudentTranscript(1);
SELECT fn_GetTotalCredits(1);
