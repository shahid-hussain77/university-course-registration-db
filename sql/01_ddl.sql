CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(50)
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT,
    total_credits_earned INT DEFAULT 0,
    cgpa DECIMAL(3,2) DEFAULT 0.00,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Course (
    course_code VARCHAR(10) PRIMARY KEY,
    course_title VARCHAR(100) NOT NULL,
    credit_hours INT NOT NULL CHECK (credit_hours BETWEEN 1 AND 6),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Prerequisite (
    course_code VARCHAR(10),
    prereq_code VARCHAR(10),
    PRIMARY KEY (course_code, prereq_code),
    FOREIGN KEY (course_code) REFERENCES Course(course_code),
    FOREIGN KEY (prereq_code) REFERENCES Course(course_code)
);

CREATE TABLE Section (
    section_id INT PRIMARY KEY,
    course_code VARCHAR(10) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    instructor_id INT,
    capacity INT NOT NULL CHECK (capacity > 0),
    room VARCHAR(20),
    time_slot VARCHAR(50),
    FOREIGN KEY (course_code) REFERENCES Course(course_code),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    grade CHAR(2),
    status VARCHAR(20) DEFAULT 'enrolled',
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (section_id) REFERENCES Section(section_id),
    UNIQUE (student_id, section_id)
);

CREATE TABLE GPA_Audit (
    audit_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    semester_gpa DECIMAL(3,2),
    cumulative_gpa DECIMAL(3,2),
    audit_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);