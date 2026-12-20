USE UniversityDB;

INSERT INTO Department VALUES (1, 'Computer Science', 'Block A');
INSERT INTO Department VALUES (2, 'Electrical Engineering', 'Block B');
INSERT INTO Department VALUES (3, 'Business Administration', 'Block C');
INSERT INTO Department VALUES (4, 'Mathematics', 'Block D');

INSERT INTO Instructor VALUES (101, 'Dr. Ahmed Khan', 'ahmed.khan@uni.edu', 1);
INSERT INTO Instructor VALUES (102, 'Dr. Sana Ali', 'sana.ali@uni.edu', 1);
INSERT INTO Instructor VALUES (103, 'Dr. Bilal Raza', 'bilal.raza@uni.edu', 2);
INSERT INTO Instructor VALUES (104, 'Dr. Hina Tariq', 'hina.tariq@uni.edu', 3);
INSERT INTO Instructor VALUES (105, 'Dr. Usman Malik', 'usman.malik@uni.edu', 4);

INSERT INTO Student VALUES (1, 'Shahid Hussain', 'shahid@uni.edu', 1, 45, 3.20);
INSERT INTO Student VALUES (2, 'Ali Raza', 'ali.raza@uni.edu', 1, 30, 2.85);
INSERT INTO Student VALUES (3, 'Fatima Noor', 'fatima.noor@uni.edu', 1, 60, 3.50);
INSERT INTO Student VALUES (4, 'Hamza Sheikh', 'hamza.sheikh@uni.edu', 2, 15, 2.40);
INSERT INTO Student VALUES (5, 'Ayesha Khan', 'ayesha.khan@uni.edu', 1, 90, 3.75);
INSERT INTO Student VALUES (6, 'Bilal Ahmed', 'bilal.ahmed@uni.edu', 2, 20, 2.10);
INSERT INTO Student VALUES (7, 'Zainab Tariq', 'zainab.tariq@uni.edu', 3, 50, 3.00);
INSERT INTO Student VALUES (8, 'Usman Ali', 'usman.ali@uni.edu', 1, 10, 1.80);
INSERT INTO Student VALUES (9, 'Maryam Fatima', 'maryam.fatima@uni.edu', 4, 70, 3.60);
INSERT INTO Student VALUES (10, 'Hassan Raza', 'hassan.raza@uni.edu', 1, 35, 2.95);

INSERT INTO Course VALUES ('CS101', 'Introduction to Programming', 3, 1);
INSERT INTO Course VALUES ('CS102', 'Object Oriented Programming', 3, 1);
INSERT INTO Course VALUES ('CS201', 'Data Structures', 3, 1);
INSERT INTO Course VALUES ('CS202', 'Database Systems', 3, 1);
INSERT INTO Course VALUES ('CS301', 'Operating Systems', 3, 1);
INSERT INTO Course VALUES ('EE101', 'Basic Electronics', 3, 2);
INSERT INTO Course VALUES ('EE201', 'Digital Logic Design', 3, 2);
INSERT INTO Course VALUES ('BA101', 'Principles of Management', 3, 3);
INSERT INTO Course VALUES ('MT101', 'Calculus I', 3, 4);
INSERT INTO Course VALUES ('MT102', 'Linear Algebra', 3, 4);

INSERT INTO Prerequisite VALUES ('CS102', 'CS101');
INSERT INTO Prerequisite VALUES ('CS201', 'CS102');
INSERT INTO Prerequisite VALUES ('CS202', 'CS201');
INSERT INTO Prerequisite VALUES ('CS301', 'CS201');
INSERT INTO Prerequisite VALUES ('EE201', 'EE101');
INSERT INTO Prerequisite VALUES ('MT102', 'MT101');

INSERT INTO Section VALUES (1001, 'CS101', 'Fall2026', 101, 40, 'A-101', 'Mon-Wed 9:00-10:30');
INSERT INTO Section VALUES (1002, 'CS102', 'Fall2026', 102, 35, 'A-102', 'Tue-Thu 11:00-12:30');
INSERT INTO Section VALUES (1003, 'CS201', 'Fall2026', 101, 30, 'A-103', 'Mon-Wed 11:00-12:30');
INSERT INTO Section VALUES (1004, 'CS202', 'Spring2026', 102, 25, 'A-104', 'Tue-Thu 9:00-10:30');
INSERT INTO Section VALUES (1005, 'EE101', 'Fall2026', 103, 30, 'B-101', 'Mon-Wed 1:00-2:30');
INSERT INTO Section VALUES (1006, 'EE201', 'Spring2026', 103, 25, 'B-102', 'Tue-Thu 2:00-3:30');
INSERT INTO Section VALUES (1007, 'BA101', 'Fall2026', 104, 50, 'C-101', 'Fri 9:00-12:00');
INSERT INTO Section VALUES (1008, 'MT101', 'Fall2026', 105, 45, 'D-101', 'Mon-Wed 8:00-9:30');
INSERT INTO Section VALUES (1009, 'MT102', 'Spring2026', 105, 40, 'D-102', 'Tue-Thu 8:00-9:30');
INSERT INTO Section VALUES (1010, 'CS301', 'Fall2026', 101, 20, 'A-105', 'Fri 1:00-4:00');

INSERT INTO Enrollment VALUES (1, 1, 1001, 'A', 'completed');
INSERT INTO Enrollment VALUES (2, 1, 1002, 'B+', 'completed');
INSERT INTO Enrollment VALUES (3, 2, 1001, 'B', 'completed');
INSERT INTO Enrollment VALUES (4, 2, 1002, 'C+', 'completed');
INSERT INTO Enrollment VALUES (5, 3, 1001, 'A', 'completed');
INSERT INTO Enrollment VALUES (6, 3, 1002, 'A', 'completed');
INSERT INTO Enrollment VALUES (7, 3, 1003, 'A-', 'completed');
INSERT INTO Enrollment VALUES (8, 4, 1005, 'B', 'completed');
INSERT INTO Enrollment VALUES (9, 5, 1001, 'A', 'completed');
INSERT INTO Enrollment VALUES (10, 5, 1002, 'A', 'completed');
INSERT INTO Enrollment VALUES (11, 5, 1003, 'A', 'completed');
INSERT INTO Enrollment VALUES (12, 5, 1004, 'A-', 'completed');
INSERT INTO Enrollment VALUES (13, 6, 1005, 'C', 'completed');
INSERT INTO Enrollment VALUES (14, 7, 1007, 'B+', 'completed');
INSERT INTO Enrollment VALUES (15, 8, 1001, 'D', 'completed');
INSERT INTO Enrollment VALUES (16, 9, 1008, 'A', 'completed');
INSERT INTO Enrollment VALUES (17, 9, 1009, 'A-', 'completed');
INSERT INTO Enrollment VALUES (18, 10, 1001, 'B+', 'completed');
INSERT INTO Enrollment VALUES (19, 10, 1002, 'B', 'completed');
INSERT INTO Enrollment VALUES (20, 1, 1003, NULL, 'enrolled');
INSERT INTO Enrollment VALUES (21, 2, 1003, NULL, 'enrolled');
INSERT INTO Enrollment VALUES (22, 5, 1010, NULL, 'enrolled');
INSERT INTO Enrollment VALUES (23, 3, 1004, NULL, 'enrolled');
INSERT INTO Enrollment VALUES (24, 9, 1009, NULL, 'enrolled');

INSERT INTO GPA_Audit VALUES (1, 1, 'Fall2026', 3.30, 3.22, '2026-12-20');
INSERT INTO GPA_Audit VALUES (2, 2, 'Fall2026', 2.70, 2.80, '2026-12-20');
INSERT INTO GPA_Audit VALUES (3, 3, 'Fall2026', 3.70, 3.55, '2026-12-20');
INSERT INTO GPA_Audit VALUES (4, 4, 'Fall2026', 2.50, 2.42, '2026-12-20');
INSERT INTO GPA_Audit VALUES (5, 5, 'Fall2026', 3.80, 3.76, '2026-12-20');
INSERT INTO GPA_Audit VALUES (6, 6, 'Fall2026', 2.00, 2.08, '2026-12-20');
INSERT INTO GPA_Audit VALUES (7, 7, 'Fall2026', 3.10, 3.02, '2026-12-20');
INSERT INTO GPA_Audit VALUES (8, 8, 'Fall2026', 1.70, 1.78, '2026-12-20');
INSERT INTO GPA_Audit VALUES (9, 9, 'Fall2026', 3.65, 3.61, '2026-12-20');
INSERT INTO GPA_Audit VALUES (10, 10, 'Fall2026', 2.90, 2.93, '2026-12-20');