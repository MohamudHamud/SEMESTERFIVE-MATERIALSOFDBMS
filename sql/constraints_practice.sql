-- =============================================================
-- Creating and Viewing Constraints (citycot_university)
-- Run citycot_university_full.sql first.
-- Works in phpMyAdmin (SQL tab) and in the MySQL command line.
-- In phpMyAdmin run ONE block at a time (it stops at the first error).
-- =============================================================
USE citycot_university;

-- ---------- PART 1: CREATE TABLE with named constraints ----------
DROP TABLE IF EXISTS exams;
CREATE TABLE exams (
   exam_id      INT,
   course_code  VARCHAR(10)  NOT NULL,
   class_id     INT          NOT NULL,
   exam_date    DATE         NOT NULL,
   exam_type    VARCHAR(10)  DEFAULT 'Final',
   total_marks  INT          DEFAULT 100,
   room         VARCHAR(20),
   CONSTRAINT pk_exams        PRIMARY KEY (exam_id),
   CONSTRAINT uq_exams_slot   UNIQUE (course_code, class_id, exam_type),
   CONSTRAINT chk_exams_marks CHECK (total_marks BETWEEN 10 AND 100),
   CONSTRAINT chk_exams_type  CHECK (exam_type IN ('Midterm', 'Final', 'Quiz')),
   CONSTRAINT fk_exams_course FOREIGN KEY (course_code)
        REFERENCES courses(course_code)
        ON DELETE RESTRICT ON UPDATE CASCADE,
   CONSTRAINT fk_exams_class  FOREIGN KEY (class_id)
        REFERENCES classes(class_id)
        ON DELETE CASCADE
);

INSERT INTO exams VALUES
 (1, 'CS201', 2, '2026-12-15', 'Final',   100, 'Lab 1'),
 (2, 'CS201', 2, '2026-11-02', 'Midterm',  20, 'Lab 1'),
 (3, 'IT210', 3, '2026-12-16', 'Final',   100, 'Room 5');
SELECT * FROM exams;

-- ---------- PART 2: Test the new constraints (each should FAIL) ----------
INSERT INTO exams VALUES (4, 'CS201', 2, '2026-12-20', 'Final', 100, 'Lab 2');   -- uq_exams_slot  -> 1062
INSERT INTO exams VALUES (4, 'CS101', 1, '2026-12-20', 'Final', 150, 'Lab 2');   -- chk_exams_marks -> 4025
INSERT INTO exams VALUES (4, 'CS101', 1, '2026-12-20', 'Test',  100, 'Lab 2');   -- chk_exams_type  -> 4025
INSERT INTO exams VALUES (4, 'XX999', 1, '2026-12-20', 'Final', 100, 'Lab 2');   -- fk_exams_course -> 1452
INSERT INTO exams (exam_id, course_code, class_id) VALUES (4, 'CS101', 1);       -- exam_date NOT NULL -> 1364

-- DEFAULT values are used when a column is left out
INSERT INTO exams (exam_id, course_code, class_id, exam_date) VALUES (4, 'CS101', 1, '2026-12-18');
SELECT * FROM exams WHERE exam_id = 4;

-- ---------- PART 3: ADD constraints to an existing table (ALTER TABLE) ----------
ALTER TABLE courses   ADD CONSTRAINT uq_courses_title UNIQUE (title);
ALTER TABLE lecturers ADD CONSTRAINT chk_lecturers_hire CHECK (hire_date >= '2000-01-01');
UPDATE exams SET room = 'Main Hall' WHERE room IS NULL;   -- fix existing rows first
ALTER TABLE exams     MODIFY room VARCHAR(20) NOT NULL;
ALTER TABLE exams     ALTER room SET DEFAULT 'Main Hall';

-- A constraint cannot be added if existing rows break it:
ALTER TABLE students ADD CONSTRAINT chk_students_gpa_min CHECK (gpa >= 2.0);
-- -> ERROR 4025: CONSTRAINT `chk_students_gpa_min` failed (student 1008 has gpa 1.95)

-- ---------- PART 4: VIEW constraints ----------
SHOW CREATE TABLE exams;

SELECT CONSTRAINT_NAME, TABLE_NAME, CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'citycot_university' AND TABLE_NAME = 'exams';

SELECT TABLE_NAME, CONSTRAINT_TYPE, COUNT(*) AS how_many
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'citycot_university'
GROUP BY TABLE_NAME, CONSTRAINT_TYPE
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT TABLE_NAME, CONSTRAINT_NAME, CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'citycot_university'
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME,
       REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'citycot_university'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, REFERENCED_TABLE_NAME, UPDATE_RULE, DELETE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'citycot_university'
ORDER BY TABLE_NAME;

SHOW INDEX FROM exams;

-- ---------- PART 5: DROP constraints ----------
ALTER TABLE courses   DROP INDEX uq_courses_title;          -- UNIQUE
ALTER TABLE lecturers DROP CONSTRAINT chk_lecturers_hire;   -- CHECK
ALTER TABLE exams     DROP FOREIGN KEY fk_exams_class;      -- FOREIGN KEY
ALTER TABLE exams     ALTER room DROP DEFAULT;              -- DEFAULT
ALTER TABLE exams     MODIFY room VARCHAR(20) NULL;         -- NOT NULL
SHOW CREATE TABLE exams;
