-- Quiz: Nobel QUIZ (Tutorial 3)
-- Source: https://sqlzoo.net/wiki/Nobel_Quiz

-- 1. Code which shows the name of winners beginning with C and ending in n
SELECT winner FROM nobel WHERE winner LIKE 'C%' AND winner LIKE '%n';

-- 2. Code that shows how many Chemistry awards were given between 1950 and 1960
SELECT COUNT(subject) FROM nobel WHERE subject = 'Chemistry' AND yr BETWEEN 1950 and 1960;

-- 3. Code that shows the amount of years where no Medicine awards were given
SELECT COUNT(DISTINCT yr) FROM nobel WHERE yr NOT IN (SELECT DISTINCT yr FROM nobel WHERE subject = 'Medicine');

-- 4. Result from: SELECT subject, winner FROM nobel WHERE winner LIKE 'Sir%' AND yr LIKE '196%'
-- Medicine    | Sir John Eccles
-- Medicine    | Sir Frank Macfarlane Burnet

-- 5. Code which shows the year when neither a Physics or Chemistry award was given
SELECT yr FROM nobel WHERE yr NOT IN(SELECT yr FROM nobel WHERE subject IN ('Chemistry','Physics'));

-- 6. Code which shows years when a Medicine award was given but no Peace or Literature award was
SELECT DISTINCT yr FROM nobel
 WHERE subject='Medicine'
   AND yr NOT IN(SELECT yr FROM nobel WHERE subject='Literature')
   AND yr NOT IN(SELECT yr FROM nobel WHERE subject='Peace');

-- 7. Result from: SELECT subject, COUNT(subject) FROM nobel WHERE yr ='1960' GROUP BY subject
-- Chemistry    | 1
-- Literature   | 1
-- Medicine     | 2
-- Peace        | 1
-- Physics      | 1
