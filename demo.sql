CREATE DATABASE college_db;
use college_db;
CREATE TABLE Students(student_id int PRIMARY KEY,name VARCHAR(40),email VARCHAR(40) UNIQUE, gender VARCHAR(20),dob date, department_id int);
DESC Students;
CREATE  TABLE Departments(department_id int PRIMARY KEY, department_name VARCHAR (40));
DESC Departments;
CREATE TABLE Courses(course_id int PRIMARY KEY, course_name VARCHAR(30), department_id int, credits int);
DESC Courses;
CREATE TABLE Enrollments(enrollment_id int PRIMARY KEY, student_id int, course_id int, enrollment_date date, FOREIGN KEY (student_id) REFERENCES Students(student_id), FOREIGN KEY (course_id)REFERENCES Courses (course_id));
DESC Enrollments;
CREATE TABLE Marks(mark_id int PRIMARY KEY, student_id int, course_id int,mark_obtained int, FOREIGN KEY (student_id)REFERENCES Students(student_id), FOREIGN KEY (course_id)REFERENCES Courses(course_id)); 
DESC Marks;
ALTER TABLE Students ADD CONSTRAINT fk_students_department FOREIGN KEY (department_id ) REFERENCES Departments (department_id );
ALTER TABLE Courses  ADD CONSTRAINT fk_department FOREIGN KEY (department_id ) REFERENCES Departments (department_id );
ALTER TABLE Marks  ADD CONSTRAINT chk_marks_range CHECK (mark_obtained BETWEEN 0 AND 100);
ALTER TABLE Courses   ADD CONSTRAINT chk_credits_positive CHECK (credits>0);
INSERT INTO Departments  VALUES
(1, 'Computer Science'),
(2, 'Mechanical'),
(3, 'Electrical'),
(4, 'Civil'),
(5, 'Electronics');
SELECT *from Departments;
INSERT INTO Students  VALUES
(1,'Asha','asha@gmail.com','F','2002-05-10',1),
(2,'Ravi','ravi@gmail.com','M','2001-03-12',1),
(3,'Neha','neha@gmail.com','F','2002-08-22',2),
(4,'Arjun','arjun@gmail.com','M','2001-11-05',3),
(5,'Priya','priya@gmail.com','F','2002-01-18',4),
(6,'Karan','karan@gmail.com','M','2001-07-14',5),
(7,'Divya','divya@gmail.com','F','2002-09-09',1),
(8,'Amit','amit@gmail.com','M','2001-12-01',2),
(9,'Suman','suman@gmail.com','F','2002-06-30',3),
(10,'Rahul','rahul@gmail.com','M','2001-04-25',4);
SELECT *from Students;
INSERT INTO Courses VALUES
(101,'DBMS',1,4),
(102,'Python',1,3),
(103,'Thermodynamics',2,4),
(104,'Circuits',3,3),
(105,'Structures',4,4),
(106,'Electronics Basics',5,3),
(107,'AI',1,4),
(108,'Machine Design',2,4);
SELECT *from Courses;
INSERT INTO Enrollments VALUES
(1,1,101,'2024-01-10'),
(2,1,102,'2024-01-10'),
(3,2,101,'2024-01-11'),
(4,2,107,'2024-01-11'),
(5,3,103,'2024-01-12'),
(6,4,104,'2024-01-13'),
(7,5,105,'2024-01-14'),
(8,6,106,'2024-01-15'),
(9,7,101,'2024-01-16'),
(10,8,103,'2024-01-17'),
(11,9,104,'2024-01-18'),
(12,10,105,'2024-01-19'),
(13,3,108,'2024-01-20'),
(14,7,102,'2024-01-21'),
(15,8,108,'2024-01-22');
SELECT *from Enrollments;
INSERT INTO Marks VALUES
(1,1,101,85),
(2,1,102,90),
(3,2,101,78),
(4,2,107,88),
(5,3,103,70),
(6,4,104,65),
(7,5,105,92),
(8,6,106,55),
(9,7,101,80),
(10,8,103,75),
(11,9,104,68),
(12,10,105,74);
SELECT *from Marks;
SELECT *from Students;
SELECT * FROM Students WHERE department_id = 1;
SELECT C.course_name, D.department_name
FROM Courses C
JOIN Departments D ON C.department_id = D.department_id;
SELECT student_id
FROM Enrollments
GROUP BY student_id
HAVING COUNT(course_id) > 1;
SELECT DISTINCT S.name
FROM Students S
JOIN Marks M ON S.student_id = M.student_id
WHERE M.mark_obtained > 75;
SELECT S.name, C.course_name, M.mark_obtained
FROM Students S
JOIN Marks M ON S.student_id = M.student_id
JOIN Courses C ON M.course_id = C.course_id;
SELECT S.name
FROM Students S
LEFT JOIN Marks M ON S.student_id = M.student_id
WHERE M.mark_id IS NULL;
SELECT D.department_name, COUNT(S.student_id) AS student_count
FROM Departments D
LEFT JOIN Students S ON D.department_id = S.department_id
GROUP BY D.department_name;
SELECT C.course_name, AVG(M.mark_obtained) AS avg_marks
FROM Courses C
JOIN Marks M ON C.course_id = M.course_id
GROUP BY C.course_name;
