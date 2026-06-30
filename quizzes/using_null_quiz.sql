-- Quiz: Using Null QUIZ (Tutorial 8)
-- Source: https://sqlzoo.net/wiki/Using_Null_Quiz

-- 1. Code which uses an outer join correctly
SELECT teacher.name, dept.name FROM teacher LEFT OUTER JOIN dept ON (teacher.dept = dept.id);

-- 2. Statement that shows the name of department which employs Cutflower
SELECT dept.name FROM teacher JOIN dept ON (dept.id = teacher.dept) WHERE teacher.name = 'Cutflower';

-- 3. Code which uses a JOIN to show a list of all the departments and number of employed teachers
SELECT dept.name, COUNT(teacher.name) FROM teacher RIGHT JOIN dept ON dept.id = teacher.dept GROUP BY dept.name;

-- 4. SELECT name, dept, COALESCE(dept, 0) AS result FROM teacher will:
-- set dept value of all teachers without department to 0

-- 5. Query result for digit column (CASE WHEN phone = 2752...)
-- NULL for all teachers

-- 6. Result from:
-- SELECT name, CASE WHEN dept IN (1) THEN 'Computing' ELSE 'Other' END FROM teacher
-- Shrivell   | Computing
-- Throd      | Computing
-- Splint     | Computing
-- Spiregrain | Other
-- Cutflower  | Other
-- Deadyawn   | Other
