-- Tutorial 8: Using Null
-- Source: https://sqlzoo.net/wiki/Using_Null
-- Tables: teacher(id, dept, name, phone, mobile), dept(id, name)

-- 1. Finding NULL - list the teachers who have NULL for their department
SELECT name FROM teacher WHERE dept IS NULL;

-- 2. INNER JOIN - shows teacher.name and dept.name where teacher has a department
SELECT teacher.name, dept.name FROM teacher INNER JOIN dept ON (teacher.dept = dept.id);

-- 3. Include NULL values in a JOIN - use a different JOIN so that all teachers are listed
SELECT teacher.name, dept.name FROM teacher LEFT JOIN dept ON (teacher.dept = dept.id);

-- 4. Include all unmatched rows - use a different JOIN so that all departments are listed
SELECT teacher.name, dept.name FROM teacher RIGHT JOIN dept ON (teacher.dept = dept.id);

-- 5. COALESCE - print the mobile number, use '07986 444 2266' if no number given; show teacher name and mobile
SELECT name, COALESCE(mobile, '07986 444 2266') FROM teacher;

-- 6. Substitute for NULL - teacher name and department name, use 'None' where there is no department
SELECT teacher.name, COALESCE(dept.name, 'None') FROM teacher LEFT JOIN dept ON (teacher.dept = dept.id);

-- 7. Counting non-NULL - COUNT of teachers and COUNT of mobile phones
SELECT COUNT(name), COUNT(mobile) FROM teacher;

-- 8. Number of staff by department - each department and the number of staff; RIGHT JOIN to ensure Engineering is listed
SELECT dept.name, COUNT(teacher.name) FROM teacher RIGHT JOIN dept ON (teacher.dept = dept.id) GROUP BY dept.name;

-- 9. CASE - name of each teacher followed by 'Sci' if dept 1 or 2, 'Art' otherwise
SELECT name, CASE WHEN dept IN (1, 2) THEN 'Sci' ELSE 'Art' END FROM teacher;

-- 10. CASE default - 'Sci' if dept 1 or 2, 'Art' if dept 3, 'None' otherwise
SELECT name, CASE WHEN dept IN (1, 2) THEN 'Sci' WHEN dept = 3 THEN 'Art' ELSE 'None' END FROM teacher;
