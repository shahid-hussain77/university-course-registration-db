# Testing and Validation

| # | Test | Input | Expected | Actual | Pass/Fail |
|---|------|-------|----------|--------|-----------|
| 1 | Primary key uniqueness | INSERT Student(1, ...) duplicate | Error | Duplicate entry error | Pass |
| 2 | Foreign key restriction | INSERT Enrollment(student_id=999) | Error | FK constraint fails | Pass |
| 3 | NOT NULL constraint | INSERT Student(NULL name) | Error | Column cannot be null | Pass |
| 4 | CHECK constraint | INSERT Course credit_hours=10 | Error | Check constraint violated | Pass |
| 5 | UNIQUE constraint | INSERT Student duplicate email | Error | Duplicate entry | Pass |
| 6 | ON DELETE CASCADE | Delete section with enrollments | Enrollments deleted | Cascade works | Pass |
| 7 | Trigger test | UPDATE Enrollment status='completed' | GPA_Audit row inserted | Row inserted | Pass |
| 8 | View test | SELECT * FROM vw_StudentEnrollment | Joined rows | Correct output | Pass |
| 9 | Procedure test | CALL sp_GetStudentTranscript(1) | Transcript rows | Correct output | Pass |
| 10 | Function test | SELECT fn_GetTotalCredits(1) | Total credits | Correct number | Pass |
