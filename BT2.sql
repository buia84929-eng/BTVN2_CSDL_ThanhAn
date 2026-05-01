CREATE DATABASE btvn2;
USE btvn2;

CREATE TABLE teachers (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE courses (
	id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id VARCHAR(10),
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female'))
);

CREATE TABLE enrollments (
    id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers 
VALUES	('T01', 'Nguyen Van A - IT', 1000),
		('T02', 'Tran Thi B - Business', 1200),
		('T03', 'Le Van C - IT', 1100);

INSERT INTO courses 
VALUES	('C01', 'SQL Basics', 'T01', 3, 500),
		('C02', 'Java Programming', 'T01', 4, 700),
		('C03', 'Web Development', 'T03', 3, 600),
		('C04', 'Marketing 101', 'T02', 2, 400),
		('C05', 'Data Structures', 'T03', 4, 800),
		('C06', 'Soft Skills', NULL, 2, 300); 

INSERT INTO students 
VALUES	('S01', 'Nguyen A', '2003-01-01', 'Male'),
		('S02', 'Tran B', '2003-02-02', 'Female'),
		('S03', 'Le C', '2003-03-03', 'Male'),
		('S04', 'Pham D', '2003-04-04', 'Female'),
		('S05', 'Hoang E', '2003-05-05', 'Male'),
		('S06', 'Vu F', '2003-06-06', 'Female'),
		('S07', 'Dang G', '2003-07-07', 'Male'),
		('S08', 'Bui H', '2003-08-08', 'Female'),
		('S09', 'Do I', '2003-09-09', 'Male'),
		('S10', 'Ngo K', '2003-10-10', 'Female');

INSERT INTO enrollments 
VALUES	('E01','S01','C01','2024-01-01',8.5),
		('E02','S02','C01','2024-01-02',7.0),
		('E03','S03','C02','2024-01-03',9.0),
		('E04','S04','C02','2024-01-04',NULL),
		('E05','S05','C03','2024-01-05',6.5),
		('E06','S06','C03','2024-01-06',7.5),
		('E07','S07','C04','2024-01-07',8.0),
		('E08','S08','C04','2024-01-08',NULL), 
		('E09','S09','C05','2024-01-09',9.5),
		('E10','S10','C05','2024-01-10',8.0),
		('E11','S01','C06','2024-01-11',7.0),
		('E12','S02','C06','2024-01-12',6.0),
		('E13','S03','C01','2024-01-13',8.0),
		('E14','S04','C03','2024-01-14',7.5),
		('E15','S05','C02','2024-01-15',8.5);

SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t 
ON c.teacher_id = t.id;

SELECT full_name,date_of_birth,gender
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.full_name,
    s.id AS student_id,
    e.score
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
WHERE c.course_name = 'Web Development'
AND e.score IS NOT NULL
ORDER BY e.score DESC;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s 
    ON e.student_id = s.id
JOIN courses c 
    ON e.course_id = c.id
LEFT JOIN teachers t 
    ON c.teacher_id = t.id
ORDER BY s.full_name;