# Normalization

## Functional Dependencies (Student Table)

student_id -> student_name, email, department_id, total_credits_earned, cgpa

## Unnormalized Table

StudentCourse(student_id, student_name, email, department_id, course_code, course_title, grade)

## 1NF (Atomic Values)

Student(student_id, student_name, email, department_id)
Enrollment(student_id, course_code, grade)

## 2NF (No Partial Dependency)

Enrollment(student_id, course_code, grade) - composite PK, grade depends on full key.
Course(course_code, course_title)

## 3NF (No Transitive Dependency)

Student(student_id, student_name, email, department_id)
Department(department_id, department_name, building)
Course(course_code, course_title, credit_hours, department_id)
Enrollment(enrollment_id, student_id, section_id, grade, status)

## Final Statement

All tables in UniversityDB are in Third Normal Form (3NF).
