# Entity Relationship Diagram (ERD) Explanation

## Entities and Attributes
- Department(department_id PK, department_name, building)
- Instructor(instructor_id PK, instructor_name, email, department_id FK)
- Student(student_id PK, student_name, email, department_id FK, total_credits_earned, cgpa)
- Course(course_code PK, course_title, credit_hours, department_id FK)
- Prerequisite(course_code PK/FK, prereq_code PK/FK)
- Section(section_id PK, course_code FK, semester, instructor_id FK, capacity, room, time_slot)
- Enrollment(enrollment_id PK, student_id FK, section_id FK, grade, status)
- GPA_Audit(audit_id PK, student_id FK, semester, semester_gpa, cumulative_gpa, audit_date)

## Relationships and Cardinality
1. Department 1:M Student - One department has many students.
2. Department 1:M Instructor - One department has many instructors.
3. Department 1:M Course - One department offers many courses.
4. Instructor 1:M Section - One instructor teaches many sections.
5. Course 1:M Section - One course can have many sections.
6. Student 1:M Enrollment - One student has many enrollments.
7. Section 1:M Enrollment - One section has many enrollments.
8. Student 1:M GPA_Audit - One student has many GPA audit records.
9. Course M:N Course via Prerequisite - A course can have many prerequisites and can be a prerequisite for many courses. Resolved using Prerequisite junction table with composite PK (course_code, prereq_code).

## Weak Entities and Multi-valued Attributes
- Prerequisite is an associative (junction) entity resolving the M:N relationship.
- No multivalued attributes remain; all are atomic in 1NF.
