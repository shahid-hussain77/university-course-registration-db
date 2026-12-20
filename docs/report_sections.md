# Report Sections

## 1. Abstract
University Course Registration, Prerequisite & GPA Audit Database is a relational database system designed for the Department of Robotics & Artificial Intelligence. It manages departments, instructors, students, courses, sections, prerequisites, enrollments, and GPA audit records. The system enforces prerequisite rules, unique enrollment per section, capacity limits, and valid grade constraints. It delivers 18 analytical queries, views, indexes, a stored procedure, a function, a trigger, and role-based security to support registration and GPA reporting.

## 2. Objectives
- Store and manage department, instructor, student, course, section, and enrollment records without duplication.
- Enforce prerequisite rules before a student enrolls in a course.
- Track completed credits and audit semester/cumulative GPA automatically via trigger.
- Provide 18 SQL reports covering joins, aggregates, subqueries, and set operations.
- Implement views, indexes, procedures, triggers, transactions, and role-based security.

Change since P1: Scope narrowed to 8 core tables with a Prerequisite junction table and GPA_Audit table; UI was not part of scope.

## 3. Requirements Analysis and Business Rules

### Entities and Attributes
- Department(department_id, department_name, building)
- Instructor(instructor_id, instructor_name, email, department_id)
- Student(student_id, student_name, email, department_id, total_credits_earned, cgpa)
- Course(course_code, course_title, credit_hours, department_id)
- Prerequisite(course_code, prereq_code)
- Section(section_id, course_code, semester, instructor_id, capacity, room, time_slot)
- Enrollment(enrollment_id, student_id, section_id, grade, status)
- GPA_Audit(audit_id, student_id, semester, semester_gpa, cumulative_gpa, audit_date)

### Business Rules
1. Each student has a unique student_id and unique email.
2. Each course has a unique course_code and credit_hours between 1 and 6.
3. A student can enroll in a section only once (UNIQUE student_id, section_id).
4. A section cannot exceed its capacity.
5. A course can have multiple prerequisites, and a course can be a prerequisite for multiple courses (M:N via Prerequisite).
6. Each section is taught by exactly one instructor; an instructor can teach many sections.
7. Each section belongs to exactly one course; a course can have many sections.
8. A student can have many enrollment records and many GPA audit records.
9. Grade must be a valid letter grade; status defaults to 'enrolled'.
10. GPA audit records are generated when an enrollment status becomes 'completed'.

### Assumptions
- Credit hours are between 1 and 6.
- Each section has one instructor and one course.
- Only completed enrollments count toward credits and GPA.

### Users
- Admin: full access to all tables, users, and privileges.
- Instructor: read access to sections, courses, and student enrollments for their sections.
- Student: read access to own enrollment, grades, and GPA audit.
- Report user: read-only access for reporting queries.

## 4. ERD Explanation
See docs/erd_explanation.md. The ERD contains 8 entities, all 1:M relationships except Course-Course M:N resolved via Prerequisite junction table. Department is parent for Student, Instructor, Course. Instructor and Course are parents for Section. Student and Section are parents for Enrollment. Student is parent for GPA_Audit.

## 5. Relational Schema and Keys
See docs/relational_schema.md. Primary keys chosen as surrogate INT IDs for Department, Instructor, Student, Section, Enrollment, GPA_Audit; natural keys course_code (Course) and composite (course_code, prereq_code) for Prerequisite. Referential integrity maintained with FOREIGN KEY constraints; parent tables created before child tables.

## 6. Normalization
See docs/normalization.md. All tables are in 3NF: atomic values (1NF), no partial dependency (2NF), no transitive dependency (3NF). Prerequisite is a junction table.

## 7. Data Dictionary
See docs/data_dictionary.md. Every table documented with column name, data type, size, constraint, and description using consistent snake_case naming.

## 8. DDL
See sql/01_ddl.sql. Creates UniversityDB and 8 tables with PK, FK, NOT NULL, UNIQUE, CHECK, DEFAULT constraints in parent-before-child order.

## 9. DML
See sql/02_dml_insert.sql. Inserts 4 departments, 5 instructors, 10 students, 10 courses, 6 prerequisites, 10 sections, 24 enrollments, 10 GPA audit rows. UPDATE and DELETE examples with before/after screenshots to be attached from MySQL execution.

## 10. SQL Queries and Reports
See sql/03_queries.sql. 18 queries covering SELECT, WHERE, ORDER BY, GROUP BY, HAVING, JOINs, subqueries, aggregates, and UNION. Queries 5, 14, 16, 17 serve as reports (department average GPA, total credits per student, section capacity vs enrolled, GPA audit ranking).

## 11. Advanced Database Objects
See sql/04_views_indexes.sql and sql/05_procedures_triggers.sql. Two views (vw_StudentEnrollment, vw_DepartmentGPA), three indexes (idx_student_email, idx_enrollment_student, idx_section_course), one stored procedure (sp_GetStudentTranscript), one function (fn_GetTotalCredits), one trigger (trg_AfterEnrollmentUpdate). Transaction demo with COMMIT and ROLLBACK to be attached as screenshot.

## 12. Security, Backup and Recovery
See sql/06_security_backup.sql. Two users: db_admin (ALL PRIVILEGES) and report_user (SELECT only, INSERT/UPDATE/DELETE revoked). Backup via mysqldump, restore via mysql. Integrity protected by constraints; passwords hashed at application layer.

## 13. Testing and Validation
See docs/testing.md. 10 test cases covering PK uniqueness, FK restriction, NOT NULL, CHECK, UNIQUE, cascade, trigger, view, procedure, function.

## 14. Challenges Faced
1. Problem: Foreign key creation failed when child table created before parent. Cause: Wrong table order. Solution: Reordered DDL so parent tables (Department, Course, Instructor, Student) are created first. Lesson: Always create parent tables before child tables.
2. Problem: M:N Course-Course prerequisite relationship could not be represented directly. Cause: Relational model does not support M:N directly. Solution: Created Prerequisite junction table with composite PK (course_code, prereq_code) and two FKs to Course. Lesson: M:N always requires a junction table.
3. Problem: Git push failed with "Could not resolve host: github.com" repeatedly. Cause: ISP DNS intermittently failed to resolve github.com. Solution: Retried push and configured hosts file mapping github.com to GitHub IP plus ipconfig /flushdns. Lesson: Network/DNS issues can mimic Git errors; verify with ping/nslookup.
4. Problem: Trigger with DELIMITER failed in MySQL client. Cause: DELIMITER is a client command, not server SQL. Solution: Set DELIMITER // before trigger/procedure and reset DELIMITER ; after. Lesson: DELIMITER is client-side and must be handled correctly.

## 15. Conclusion and Future Work
Conclusion: The University Course Registration, Prerequisite & GPA Audit Database was designed, normalized to 3NF, implemented in MySQL with 8 tables, full constraints, 24 sample enrollments, 18 queries, 2 views, 3 indexes, 1 procedure, 1 function, 1 trigger, and role-based security. It meets all P2 objectives: registration, prerequisite enforcement, GPA audit, reporting, and security.

Limitations: Sample data is small (10 students, 10 courses); no frontend UI; GPA calculation inside trigger is simplified.

Future Work: (1) Add a web frontend and backend API; (2) Add more advanced indexing and query optimization; (3) Implement full GPA calculation from letter grades; (4) Deploy on cloud with automated backups.

## 16. Team Contribution
This project was completed individually by Shahid Hussain (Registration No: [YOUR REG NO]). All tasks-ERD, relational schema, data dictionary, DDL, DML, queries, views, indexes, procedures, triggers, security, normalization, testing, documentation, and Git workflow-were performed by Shahid Hussain.

## 17. References
1. Elmasri, R. and Navathe, S.B., Fundamentals of Database Systems, 7th ed., Pearson, 2016.
2. Silberschatz, A., Korth, H.F. and Sudarshan, S., Database System Concepts, 7th ed., McGraw-Hill, 2019.
3. MySQL 8.0 Reference Manual, Oracle Corporation, https://dev.mysql.com/doc/refman/8.0/en/
4. draw.io Diagrams, https://app.diagrams.net/
