# Data Dictionary

## Department
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| department_id | INT | - | PK | Unique department ID |
| department_name | VARCHAR | 100 | NOT NULL, UNIQUE | Department name |
| building | VARCHAR | 50 | - | Building location |

## Instructor
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| instructor_id | INT | - | PK | Unique instructor ID |
| instructor_name | VARCHAR | 100 | NOT NULL | Instructor full name |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | Instructor email |
| department_id | INT | - | FK | References Department |

## Student
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| student_id | INT | - | PK | Unique student ID |
| student_name | VARCHAR | 100 | NOT NULL | Student full name |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | Student email |
| department_id | INT | - | FK | References Department |
| total_credits_earned | INT | - | DEFAULT 0 | Total completed credits |
| cgpa | DECIMAL | 3,2 | DEFAULT 0.00 | Cumulative GPA |

## Course
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| course_code | VARCHAR | 10 | PK | Unique course code |
| course_title | VARCHAR | 100 | NOT NULL | Course title |
| credit_hours | INT | - | NOT NULL, CHECK 1-6 | Credit hours |
| department_id | INT | - | FK | References Department |

## Prerequisite
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| course_code | VARCHAR | 10 | PK, FK | Course needing prereq |
| prereq_code | VARCHAR | 10 | PK, FK | Prerequisite course |

## Section
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| section_id | INT | - | PK | Unique section ID |
| course_code | VARCHAR | 10 | FK, NOT NULL | References Course |
| semester | VARCHAR | 20 | NOT NULL | Semester name |
| instructor_id | INT | - | FK | References Instructor |
| capacity | INT | - | NOT NULL, CHECK > 0 | Max students |
| room | VARCHAR | 20 | - | Room number |
| time_slot | VARCHAR | 50 | - | Class timing |

## Enrollment
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| enrollment_id | INT | - | PK | Unique enrollment ID |
| student_id | INT | - | FK, NOT NULL | References Student |
| section_id | INT | - | FK, NOT NULL | References Section |
| grade | CHAR | 2 | - | Letter grade |
| status | VARCHAR | 20 | DEFAULT enrolled | Enrollment status |

## GPA_Audit
| Name | Data Type | Size | Constraint | Description |
|------|-----------|------|------------|-------------|
| audit_id | INT | - | PK | Unique audit ID |
| student_id | INT | - | FK, NOT NULL | References Student |
| semester | VARCHAR | 20 | NOT NULL | Semester name |
| semester_gpa | DECIMAL | 3,2 | - | Semester GPA |
| cumulative_gpa | DECIMAL | 3,2 | - | Cumulative GPA |
| audit_date | DATE | - | DEFAULT CURRENT_DATE | Audit date |
