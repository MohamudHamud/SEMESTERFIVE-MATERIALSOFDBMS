-- =============================================================
-- Chapter 6: Testing Integrity Constraints (Lab Activity 6)
-- Database: citycot_university  (run citycot_university.sql first)
--
-- HOW TO USE IN phpMyAdmin:
--   * Click the citycot_university database, then the SQL tab.
--   * Copy ONE test at a time, click Go, and record the error.
--     (phpMyAdmin stops at the first error, so do not run the
--      whole file at once - except Part 5, which is all valid.)
--   * Error numbers shown are from MariaDB (XAMPP). In MySQL 8,
--     a CHECK error appears as ERROR 3819 instead of 4025.
--   * To start again with clean data, re-run citycot_university.sql.
-- =============================================================
USE citycot_university;


-- =============================================================
-- PART 1: The statements from Section 6.3 (all should FAIL)
-- =============================================================

-- 1.1 DOMAIN constraint: GPA 4.50 is outside the domain 0 - 4
-- Expected: ERROR 4025 (23000): CONSTRAINT `students.gpa` failed
INSERT INTO students (first_name, last_name, gender, gpa)
VALUES ('Amina', 'Said', 'F', 4.50);

-- 1.2 DOMAIN constraint: gender 'X' is not in the allowed list ('M','F')
-- Expected: ERROR 4025 (23000): CONSTRAINT `students.gender` failed
INSERT INTO students (first_name, last_name, gender, gpa)
VALUES ('Amina', 'Said', 'X', 3.10);

-- 1.3 KEY constraint: department 10 already exists
-- Expected: ERROR 1062 (23000): Duplicate entry '10' for key 'PRIMARY'
INSERT INTO departments VALUES (10, 'Law', 'Block E', 50000);

-- 1.4 KEY constraint: email already belongs to student 1001 (UNIQUE)
-- Expected: ERROR 1062 (23000): Duplicate entry 'ayan.m@student.citycot.edu.so' for key 'email'
INSERT INTO students (first_name, last_name, email)
VALUES ('Amina', 'Said', 'ayan.m@student.citycot.edu.so');

-- 1.5 ENTITY INTEGRITY: a primary key cannot be NULL
-- Expected: ERROR 1048 (23000): Column 'dept_id' cannot be null
INSERT INTO departments (dept_id, dept_name) VALUES (NULL, 'Law');

-- 1.6 REFERENTIAL INTEGRITY: there is no department 99
-- Expected: ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
INSERT INTO students (first_name, last_name, dept_id)
VALUES ('Amina', 'Said', 99);

-- 1.7 REFERENTIAL INTEGRITY protects the referenced (parent) table
-- Expected: ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails
DELETE FROM departments WHERE dept_id = 10;


-- =============================================================
-- PART 2: Lab task 2 - one violation of each constraint
--         on the COURSES table (all should FAIL)
-- =============================================================

-- 2.1 DOMAIN: credits must be between 1 and 6
-- Expected: ERROR 4025 (23000): CONSTRAINT `courses.credits` failed
INSERT INTO courses VALUES ('CS999', 'Test Course', 8, 10, 1);

-- 2.2 KEY: course code CS101 already exists
-- Expected: ERROR 1062 (23000): Duplicate entry 'CS101' for key 'PRIMARY'
INSERT INTO courses VALUES ('CS101', 'Duplicate Code', 3, 10, 1);

-- 2.3 ENTITY INTEGRITY: course_code (primary key) cannot be NULL
-- Expected: ERROR 1048 (23000): Column 'course_code' cannot be null
INSERT INTO courses VALUES (NULL, 'No Code', 3, 10, 1);

-- 2.4 REFERENTIAL INTEGRITY: department 99 does not exist
-- Expected: ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
INSERT INTO courses VALUES ('CS998', 'Bad Department', 3, 99, 1);


-- =============================================================
-- PART 3: Review Question 5 - which constraint is violated?
-- =============================================================

-- 3.a Inserting a course with 8 credits  -> DOMAIN constraint
-- Expected: ERROR 4025 (23000): CONSTRAINT `courses.credits` failed
INSERT INTO courses VALUES ('CS997', 'Eight Credits', 8, 10, 1);

-- 3.b Inserting an enrollment for student 2000 -> REFERENTIAL INTEGRITY
-- Expected: ERROR 1452 (23000): Cannot add or update a child row ... enrollments_ibfk_1
INSERT INTO enrollments VALUES (2000, 'CS101', '2026-Fall', 70, 'B');

-- 3.c Deleting lecturer 1 while he teaches courses -> REFERENTIAL INTEGRITY
-- Expected: ERROR 1451 (23000): Cannot delete or update a parent row ... courses_ibfk_2
DELETE FROM lecturers WHERE lecturer_id = 1;

-- 3.d Inserting a second department named 'Engineering' -> KEY constraint (UNIQUE dept_name)
-- Expected: ERROR 1062 (23000): Duplicate entry 'Engineering' for key 'dept_name'
INSERT INTO departments VALUES (60, 'Engineering', 'Block E', 50000);


-- =============================================================
-- PART 4: Section 6.4 - UPDATE operations that violate constraints
-- =============================================================

-- 4.1 UPDATE of other columns -> DOMAIN constraint (marks must be 0 - 100)
-- Expected: ERROR 4025 (23000): CONSTRAINT `enrollments.marks` failed
UPDATE enrollments SET marks = 120
WHERE student_id = 1001 AND course_code = 'CS101';

-- 4.2 UPDATE of a PK while rows still refer to it -> REFERENTIAL INTEGRITY
-- Expected: ERROR 1451 (23000): Cannot delete or update a parent row
UPDATE departments SET dept_id = 11 WHERE dept_id = 10;

-- 4.3 UPDATE of an FK to a non-existent department -> REFERENTIAL INTEGRITY
-- Expected: ERROR 1452 (23000): Cannot add or update a child row
UPDATE students SET dept_id = 99 WHERE student_id = 1001;


-- =============================================================
-- PART 5: Lab task 3 - VALID inserts (these should SUCCEED)
--         You can run this whole part at once.
-- =============================================================

-- 5.1 A new department
INSERT INTO departments VALUES (60, 'Law', 'Block E', 50000);

-- 5.2 A new student in that department (student_id is AUTO_INCREMENT)
INSERT INTO students (first_name, last_name, gender, date_of_birth, city, email, phone, dept_id, gpa)
VALUES ('Amina', 'Said', 'F', '2004-05-10', 'Bosaso',
        'amina.s@student.citycot.edu.so', '0906100013', 60, 3.40);

-- 5.3 Check the result
SELECT student_id, first_name, last_name, dept_id, gpa
FROM students
WHERE dept_id = 60;


-- =============================================================
-- PART 6: Section 6.5 - Referential action ON DELETE CASCADE
--         Run Part 5 first. Run this whole part at once.
-- =============================================================

-- 6.1 Remember the ID of the student we just added (Amina)
SET @amina = (SELECT student_id FROM students
              WHERE email = 'amina.s@student.citycot.edu.so');

-- 6.2 The scholarships table from Section 6.5
DROP TABLE IF EXISTS scholarships;
CREATE TABLE scholarships (
   scholarship_id INT PRIMARY KEY,
   student_id     INT,
   amount         DECIMAL(8,2) CHECK (amount > 0),
   FOREIGN KEY (student_id) REFERENCES students(student_id)
     ON DELETE CASCADE
     ON UPDATE CASCADE
);

-- 6.3 Two scholarships for Amina, one for Hodan (1003)
INSERT INTO scholarships VALUES
 (1, @amina, 500.00),
 (2, @amina, 250.00),
 (3, 1003,   400.00);

-- 6.4 Before: 3 scholarship rows
SELECT * FROM scholarships;

-- 6.5 Delete Amina -> her scholarship rows are deleted automatically
DELETE FROM students WHERE student_id = @amina;

-- 6.6 After: only Hodan's scholarship (1003) remains
SELECT * FROM scholarships;
