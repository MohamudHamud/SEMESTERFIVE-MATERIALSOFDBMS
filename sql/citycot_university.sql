-- =============================================================
-- citycot_university: sample database for the DBMS textbook
-- (Appendix A of the course book)
-- Run in phpMyAdmin (SQL tab) or MySQL Workbench / command line
-- Running it again resets the database to its original state.
-- =============================================================
DROP DATABASE IF EXISTS citycot_university;
CREATE DATABASE citycot_university;
USE citycot_university;

CREATE TABLE departments (
   dept_id    INT           PRIMARY KEY,
   dept_name  VARCHAR(60)   NOT NULL UNIQUE,
   building   VARCHAR(30),
   budget     DECIMAL(12,2) CHECK (budget >= 0)
);

CREATE TABLE lecturers (
   lecturer_id   INT           PRIMARY KEY,
   full_name     VARCHAR(80)   NOT NULL,
   email         VARCHAR(80)   UNIQUE,
   phone         VARCHAR(20),
   salary        DECIMAL(10,2) CHECK (salary > 0),
   hire_date     DATE,
   dept_id       INT,
   supervisor_id INT,
   FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
   FOREIGN KEY (supervisor_id) REFERENCES lecturers(lecturer_id)
);

CREATE TABLE students (
   student_id    INT          PRIMARY KEY AUTO_INCREMENT,
   first_name    VARCHAR(40)  NOT NULL,
   last_name     VARCHAR(40)  NOT NULL,
   gender        CHAR(1)      CHECK (gender IN ('M','F')),
   date_of_birth DATE,
   city          VARCHAR(40)  DEFAULT 'Bosaso',
   email         VARCHAR(80)  UNIQUE,
   phone         VARCHAR(20),
   dept_id       INT,
   gpa           DECIMAL(3,2) CHECK (gpa BETWEEN 0 AND 4),
   FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
) AUTO_INCREMENT = 1001;

CREATE TABLE courses (
   course_code VARCHAR(10)  PRIMARY KEY,
   title       VARCHAR(80)  NOT NULL,
   credits     INT          NOT NULL CHECK (credits BETWEEN 1 AND 6),
   dept_id     INT          NOT NULL,
   lecturer_id INT,
   FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
   FOREIGN KEY (lecturer_id) REFERENCES lecturers(lecturer_id)
);

CREATE TABLE enrollments (
   student_id  INT,
   course_code VARCHAR(10),
   semester    VARCHAR(12),
   marks       INT CHECK (marks BETWEEN 0 AND 100),
   grade       CHAR(1),
   PRIMARY KEY (student_id, course_code, semester),
   FOREIGN KEY (student_id) REFERENCES students(student_id),
   FOREIGN KEY (course_code) REFERENCES courses(course_code)
);

INSERT INTO departments VALUES
 (10, 'Computer Science',        'Block A', 120000),
 (20, 'Information Technology',  'Block A', 95000),
 (30, 'Business Administration', 'Block B', 80000),
 (40, 'Public Health',           'Block C', 70000),
 (50, 'Engineering',             'Block D', 150000);

INSERT INTO lecturers VALUES
 (1, 'Dr. Ahmed Yusuf',   'ahmed.yusuf@citycot.edu.so',   '0907111222', 2200, '2015-09-01', 10, NULL),
 (2, 'Eng. Hodan Ali',    'hodan.ali@citycot.edu.so',     '0907222333', 1600, '2019-02-15', 10, 1),
 (3, 'Mr. Farah Abdi',    'farah.abdi@citycot.edu.so',    '0907333444', 1400, '2021-09-01', 20, 1),
 (4, 'Ms. Sahra Jama',    'sahra.jama@citycot.edu.so',    NULL,         1500, '2020-01-10', 20, 3),
 (5, 'Dr. Mohamed Nur',   'mohamed.nur@citycot.edu.so',   '0907555666', 2000, '2016-09-01', 30, NULL),
 (6, 'Ms. Ayaan Warsame', 'ayaan.warsame@citycot.edu.so', '0907666777', 1300, '2022-09-01', 30, 5),
 (7, 'Dr. Khadar Osman',  'khadar.osman@citycot.edu.so',  '0907777888', 1900, '2017-03-01', 40, NULL);

INSERT INTO students (first_name, last_name, gender, date_of_birth, city, email, phone, dept_id, gpa) VALUES
 ('Ayan',       'Mohamed', 'F', '2004-03-12', 'Bosaso',    'ayan.m@student.citycot.edu.so',       '0906100001', 10,   3.60),
 ('Ali',        'Hassan',  'M', '2003-07-25', 'Garowe',    'ali.h@student.citycot.edu.so',        '0906100002', 10,   2.90),
 ('Hodan',      'Abdi',    'F', '2004-11-02', 'Bosaso',    'hodan.a@student.citycot.edu.so',      NULL,         20,   3.85),
 ('Yusuf',      'Farah',   'M', '2002-01-19', 'Mogadishu', 'yusuf.f@student.citycot.edu.so',      '0906100004', 20,   2.40),
 ('Sahra',      'Ismail',  'F', '2003-05-30', 'Galkayo',   'sahra.i@student.citycot.edu.so',      '0906100005', 10,   3.20),
 ('Abdirahman', 'Nur',     'M', '2004-09-08', 'Bosaso',    'abdirahman.n@student.citycot.edu.so', '0906100006', 30,   3.05),
 ('Fartun',     'Ahmed',   'F', '2003-12-21', 'Hargeisa',  'fartun.a@student.citycot.edu.so',     '0906100007', 40,   3.45),
 ('Mohamed',    'Jama',    'M', '2002-06-14', 'Garowe',    'mohamed.j@student.citycot.edu.so',    NULL,         30,   1.95),
 ('Ifrah',      'Osman',   'F', '2004-02-27', 'Bosaso',    'ifrah.o@student.citycot.edu.so',      '0906100009', 20,   3.70),
 ('Khalid',     'Warsame', 'M', '2003-10-05', 'Qardho',    'khalid.w@student.citycot.edu.so',     '0906100010', 10,   2.75),
 ('Nimco',      'Yusuf',   'F', '2004-08-16', 'Mogadishu', 'nimco.y@student.citycot.edu.so',      '0906100011', 40,   3.10),
 ('Guled',      'Hassan',  'M', '2003-04-03', 'Bosaso',    'guled.h@student.citycot.edu.so',      '0906100012', NULL, 2.60);

INSERT INTO courses VALUES
 ('CS101', 'Introduction to Programming',   3, 10, 2),
 ('CS201', 'Introduction to Database',      3, 10, 1),
 ('CS301', 'Software Project Management',   3, 10, 1),
 ('IT210', 'Computer Networks',             3, 20, 3),
 ('IT220', 'Web Development',               3, 20, 4),
 ('BA110', 'Principles of Accounting',      3, 30, 5),
 ('BA205', 'Marketing Management',          2, 30, 6),
 ('PH101', 'Introduction to Public Health', 2, 40, 7),
 ('EN101', 'Engineering Mathematics',       4, 50, NULL);

INSERT INTO enrollments VALUES
 (1001,'CS101','2025-Fall',88,'A'), (1001,'CS201','2026-Spring',92,'A'), (1001,'IT220','2026-Spring',81,'B'),
 (1002,'CS101','2025-Fall',67,'C'), (1002,'CS201','2026-Spring',74,'C'),
 (1003,'IT210','2025-Fall',95,'A'), (1003,'IT220','2026-Spring',90,'A'), (1003,'CS201','2026-Spring',86,'B'),
 (1004,'IT210','2025-Fall',58,'D'), (1004,'IT220','2026-Spring',63,'D'),
 (1005,'CS101','2025-Fall',79,'C'), (1005,'CS201','2026-Spring',83,'B'), (1005,'CS301','2026-Spring',77,'C'),
 (1006,'BA110','2025-Fall',84,'B'), (1006,'BA205','2026-Spring',71,'C'),
 (1007,'PH101','2025-Fall',89,'B'),
 (1008,'BA110','2025-Fall',45,'F'), (1008,'BA205','2026-Spring',55,'D'),
 (1009,'IT210','2025-Fall',91,'A'), (1009,'CS201','2026-Spring',94,'A'),
 (1010,'CS101','2025-Fall',72,'C'), (1010,'CS201','2026-Spring',68,'C'),
 (1011,'PH101','2025-Fall',80,'B');

-- Quick check: row counts (expected 5, 7, 12, 9, 23)
SELECT 'departments' AS table_name, COUNT(*) AS total_rows FROM departments
UNION ALL SELECT 'lecturers',   COUNT(*) FROM lecturers
UNION ALL SELECT 'students',    COUNT(*) FROM students
UNION ALL SELECT 'courses',     COUNT(*) FROM courses
UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments;
