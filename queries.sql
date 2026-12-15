
-- queries.sql

USE student_course_registration;

-- Q1. Bütün tələbələri ada görə sıralayın (A → Z).
SELECT *
FROM Students
ORDER BY student_first_name ASC, student_last_name ASC;


-- Q2. Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM Courses
WHERE credits >= 4;


-- Q3. Adı verilmiş hərflə başlayan tələbələri tapın (LIKE istifadə edin).
SELECT *
FROM Students
WHERE student_first_name LIKE 'A%';


-- Q4. Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT
CONCAT(s.student_first_name, ' ', s.student_last_name) AS student_name,
c.course_title,
e.semester,
e.grade
FROM Enrollments e
INNER JOIN Students s
ON e.student_id = s.student_id
INNER JOIN Courses c
ON e.course_id = c.course_id;


-- Q5. Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT
c.course_title,
CONCAT(i.instructor_first_name, ' ', i.instructor_last_name) AS instructor_name,
d.department_name
FROM Courses c
JOIN Instructors i
ON c.instructor_id = i.instructor_id
JOIN Departments d
ON c.department_id = d.department_id;


-- Q6. Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla.
SELECT
c.course_title,
COUNT(e.student_id) AS student_count
FROM Courses c
LEFT JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title
ORDER BY c.course_title;
