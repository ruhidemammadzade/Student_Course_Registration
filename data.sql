-- data.sql

USE student_course_registration;

INSERT INTO Departments (department_name, building) VALUES
('Computer Science', 'A Building'),
('Mathematics', 'C Building'),
('Economics', 'B Building'),
('Information Technology', 'D Building');

INSERT INTO Instructors (instructor_first_name, instructor_last_name, department_id) VALUES
('Rashad', 'Hasanov', 1),
('Nigar', 'Ismayilova', 1),
('Leyla', 'Aliyeva', 2),
('Farid', 'Guliyev', 3),
('Amina', 'Karimova', 4),
('Murad', 'Ahmadov', 4);

INSERT INTO Students (student_code, student_first_name, student_last_name, email) VALUES
('S001', 'Ruhidə', 'Məmmədzadə', 'ruhidememmedzade@gmail.com'),
('S002', 'Nuray', 'Muradxanlı', 'nuraymuradxanli@gmail.com'),
('S003', 'Qureyş', 'Qədirli', 'qureyshqedirli@gmail.com'),
('S004', 'Sərvər', 'Rəhimov', 'serverrehimov@gmail.com'),
('S005', 'Məryəm', 'İbrahimzadə', 'meryemibrahimzade@gmail.com'),
('S006', 'Xəyalə', 'Vəliyeva', 'xeyaleveliyeva@gmail.com'),
('S007', 'Fərid', 'Mirzəyev', 'feridmirzeyev@gmail.com'),
('S008', 'Nicat', 'Süleymanlı', 'nicatsuleymanli@gmail.com'),
('S009', 'Amina', 'Abbasova', 'amina@gmail.com'),
('S010', 'Elvin', 'Safarov', 'elvin@gmail.com'),
('S011', 'Gunel', 'Ismayilova', 'gunel@gmail.com'),
('S012', 'Rauf', 'Jafarov', 'rauf@gmail.com'),
('S013', 'Laman', 'Quliyeva', 'laman@gmail.com'),
('S014', 'Nihat', 'Aliyev', 'nihat@gmail.com'),
('S015', 'Zahra', 'Ahmadova', 'zahra@gmail.com');

INSERT INTO Student_Phones (student_id, phone) VALUES
(1, '050-111-2233'),
(1, '055-111-2233'),
(2, '070-222-3344'),
(3, '051-333-4455'),
(3, '077-333-4455'),
(4, '050-444-5566'),
(5, '055-555-6677'),
(6, '070-666-7788'),
(7, '051-777-8899'),
(8, '050-888-9900'),
(9, '055-999-0011'),
(10, '070-101-2020'),
(11, '051-202-3030'),
(12, '050-303-4040'),
(13, '055-404-5050'),
(14, '070-505-6060');

INSERT INTO Courses
(course_code, course_title, credits, department_id, instructor_id)
VALUES
('CS101', 'Introduction to Programming', 4, 1, 1),
('CS205', 'Database Systems', 3, 1, 2),
('MATH201', 'Linear Algebra', 3, 2, 3),
('ECON110', 'Microeconomics', 3, 3, 4),
('IT210', 'Computer Networks', 4, 4, 5),
('IT220', 'Cybersecurity Fundamentals', 4, 4, 6),
('CS310', 'Data Structures', 5, 1, 1),
('MATH305', 'Statistics', 4, 2, 3),
('ECON220', 'Macroeconomics', 3, 3, 4),
('IT300', 'Cloud Computing', 5, 4, 5);

INSERT INTO Enrollments
(student_id, course_id, semester, grade)
VALUES
(1, 1, 'Fall 2026', 91),
(1, 2, 'Fall 2026', 88),
(1, 3, 'Fall 2026', 85),
(1, 5, 'Fall 2026', 94),

(2, 1, 'Fall 2026', 65),
(2, 2, 'Fall 2026', 88),
(2, 4, 'Fall 2026', 79),
(2, 6, 'Fall 2026', 82),

(3, 3, 'Fall 2026', 95),
(3, 4, 'Fall 2026', 82),
(3, 7, 'Fall 2026', 90),
(4, 1, 'Fall 2026', 76),
(4, 5, 'Fall 2026', 84),
(5, 2, 'Fall 2026', 92),
(5, 3, 'Fall 2026', 87),
(6, 1, 'Fall 2026', 73),
(6, 6, 'Fall 2026', 89),
(7, 2, 'Fall 2026', 81),
(7, 7, 'Fall 2026', 93),
(8, 3, 'Fall 2026', 78),
(8, 8, 'Fall 2026', 86),
(9, 4, 'Fall 2026', 91),
(9, 5, 'Fall 2026', 88),
(10, 1, 'Fall 2026', 69),
(10, 6, 'Fall 2026', 75),

(3, 1, 'Spring 2026', 89),
(4, 2, 'Spring 2026', 77),
(5, 4, 'Spring 2026', 85),
(6, 3, 'Spring 2026', 92),
(7, 5, 'Spring 2026', 80),
(8, 1, 'Spring 2026', 88),
(9, 2, 'Spring 2026', 94),
(10, 3, 'Spring 2026', 83),
(11, 1, 'Spring 2026', 90),
(11, 7, 'Spring 2026', 87),
(12, 2, 'Spring 2026', 79),
(12, 8, 'Spring 2026', 91),
(13, 5, 'Spring 2026', 84),
(14, 9, 'Spring 2026', 76),
(15, 1, 'Spring 2026', 85);


SELECT * FROM Departments;
SELECT * FROM Instructors;
SELECT * FROM Students;
SELECT * FROM Student_Phones;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

