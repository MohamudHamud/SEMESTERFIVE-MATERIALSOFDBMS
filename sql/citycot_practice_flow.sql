-- =============================================================
-- Practice: From Design to Real Database (citycot_university)
-- Run citycot_university_full.sql first.
-- In phpMyAdmin: select citycot_university -> SQL tab -> run ONE block at a time.
-- Error numbers are from MariaDB (XAMPP). MySQL 8 shows CHECK errors as 3819.
-- =============================================================
USE citycot_university;

-- ---------- A. External level: use the views ----------
SELECT * FROM student_portal_view WHERE city = 'Bosaso';
SELECT * FROM student_marks_view WHERE student_id IN (1001, 1003)
ORDER BY student_id, semester;
SELECT * FROM class_list_view ORDER BY class_name, student_id;
SELECT * FROM lecturer_course_view ORDER BY course_code;

-- ---------- B. Conceptual level: tables, columns and keys ----------
SHOW FULL TABLES;
DESCRIBE students;
DESCRIBE classes;

-- ---------- C. Internal level: indexes ----------
SHOW INDEX FROM enrollments;

-- ---------- D. Derived attribute: age is calculated, not stored ----------
SELECT student_id, first_name, date_of_birth,
       TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age
FROM students;

-- ---------- E. Integrity constraints (each one should FAIL) ----------
-- E1 Domain: semester_no must be 1 - 8          -> ERROR 4025 classes.semester_no
INSERT INTO classes VALUES (6, 'BCS-9A', 9, 10);

-- E2 Key: class name BCS-5A already exists      -> ERROR 1062 for key 'class_name'
INSERT INTO classes VALUES (6, 'BCS-5A', 5, 10);

-- E3 Key: same student, course and semester     -> ERROR 1062 for key 'PRIMARY'
INSERT INTO enrollments VALUES (1001, 'CS101', '2025-Fall', 70, 'B');

-- E4 Entity integrity: PK cannot be NULL        -> ERROR 1048
INSERT INTO classes (class_id, class_name, dept_id) VALUES (NULL, 'BIT-5A', 20);

-- E5 Referential integrity: class 99 does not exist -> ERROR 1452
UPDATE students SET class_id = 99 WHERE student_id = 1012;

-- E6 Referential integrity: class 2 still has students -> ERROR 1451
DELETE FROM classes WHERE class_id = 2;

-- ---------- F. Data independence ----------
-- F1 Logical: add a column (Chapter 2 example); the view still works
ALTER TABLE students ADD nationality VARCHAR(30);
SELECT * FROM student_portal_view WHERE city = 'Bosaso';

-- F2 Physical: add an index; tables and views do not change
CREATE INDEX idx_gpa ON students(gpa);
SHOW INDEX FROM students;
SELECT * FROM student_portal_view WHERE city = 'Bosaso';

-- ---------- G. ON DELETE CASCADE (multivalued attribute table) ----------
SELECT * FROM student_phones WHERE student_id = 1012;   -- 2 rows
DELETE FROM students WHERE student_id = 1012;          -- Guled has no enrollments
SELECT * FROM student_phones WHERE student_id = 1012;   -- 0 rows (cascaded)
