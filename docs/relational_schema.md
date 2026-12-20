# Relational Schema

Department(department_id PK, department_name, building)
Instructor(instructor_id PK, instructor_name, email, department_id FK)
Student(student_id PK, student_name, email, department_id FK, total_credits_earned, cgpa)
Course(course_code PK, course_title, credit_hours, department_id FK)
Prerequisite(course_code PK/FK, prereq_code PK/FK)
Section(section_id PK, course_code FK, semester, instructor_id FK, capacity, room, time_slot)
Enrollment(enrollment_id PK, student_id FK, section_id FK, grade, status)
GPA_Audit(audit_id PK, student_id FK, semester, semester_gpa, cumulative_gpa, audit_date)

## ERD to Tables Mapping
- Department 1:M Student
- Department 1:M Instructor
- Department 1:M Course
- Instructor 1:M Section
- Course 1:M Section
- Student 1:M Enrollment
- Section 1:M Enrollment
- Student 1:M GPA_Audit
- Course M:N Course (resolved via Prerequisite junction table)
