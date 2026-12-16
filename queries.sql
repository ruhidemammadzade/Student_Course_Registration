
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


-- Q7. Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün.
SELECT
c.course_title,
AVG(e.grade) AS average_grade,
COUNT(e.student_id) AS student_count
FROM Courses c
JOIN Enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title
HAVING COUNT(e.student_id) >= 3;


-- Q8. Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT
s.student_code,
CONCAT(s.student_first_name, ' ', s.student_last_name) AS student_name,
COUNT(e.course_id) AS course_count
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.semester = 'Fall 2026'
GROUP BY s.student_id, s.student_code, s.student_first_name, s.student_last_name
HAVING COUNT(e.course_id) > 3;


-- Q9. Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın.
SELECT
CONCAT(s.student_first_name, ' ', s.student_last_name) AS student_name,
AVG(e.grade) AS student_average
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_first_name, s.student_last_name
HAVING AVG(e.grade) > (
SELECT AVG(grade)
FROM Enrollments
);


-- Q10. Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT
CONCAT(s.student_first_name, ' ', s.student_last_name) AS student_name,
SUM(c.credits) AS total_credits
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
AND e.semester = 'Fall 2026'
LEFT JOIN Courses c
ON e.course_id = c.course_id
GROUP BY s.student_id, s.student_first_name, s.student_last_name
ORDER BY total_credits DESC;


-- Q11. UPDATE: Qiymət səhv daxil edilib — bir tələbənin bir kursdakı qiymətini dəyişin.
UPDATE Enrollments
SET grade = 96
WHERE student_id = 1
AND course_id = 1
AND semester = 'Fall 2026';


-- Q11-in yoxlanması
SELECT *
FROM Enrollments
WHERE student_id = 1
AND course_id = 1
AND semester = 'Fall 2026';


-- Q12. DELETE: Tələbə kursdan çıxır — həmin bir qeydiyyatı silin.
DELETE FROM Enrollments
WHERE student_id = 14
AND course_id = 9
AND semester = 'Spring 2026';


-- Q12-nin yoxlanması
SELECT *
FROM Enrollments
WHERE student_id = 14
AND course_id = 9
AND semester = 'Spring 2026';