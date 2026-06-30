-- Tutorial 3: SELECT from Nobel
-- Source: https://sqlzoo.net/wiki/SELECT_from_Nobel_Tutorial
-- Table: nobel(yr, subject, winner)

-- 1. Winners from 1950
SELECT yr, subject, winner FROM nobel WHERE yr = 1950;

-- 2. 1962 Literature
SELECT winner FROM nobel WHERE yr = 1962 AND subject = 'Literature';

-- 3. Albert Einstein - show the year and subject that won 'Albert Einstein' his prize
SELECT yr, subject FROM nobel WHERE winner = 'Albert Einstein';

-- 4. Recent Peace Prizes - give the name of 'Peace' winners since year 2000 including 2000
SELECT winner FROM nobel WHERE yr >= 2000 AND subject = 'Peace';

-- 5. Literature in the 1980's - all details of literature prize winners for 1980 to 1989 inclusive
SELECT * FROM nobel WHERE subject = 'Literature' AND yr BETWEEN 1980 AND 1989;

-- 6. Only Presidents
SELECT * FROM nobel WHERE winner IN ('Theodore Roosevelt', 'Thomas Woodrow Wilson', 'Jimmy Carter', 'Barack Obama');

-- 7. John - show the winners with first name John
SELECT winner FROM nobel WHERE winner LIKE 'John %';

-- 8. Chemistry and Physics from different years
-- Show year, subject, name of physics winners for 1980 together with chemistry winners for 1984
SELECT yr, subject, winner FROM nobel WHERE (subject = 'Physics' AND yr = 1980) OR (subject = 'Chemistry' AND yr = 1984);

-- 9. Exclude Chemists and Medics - 1980 winners excluding chemistry and medicine
SELECT yr, subject, winner FROM nobel WHERE yr = 1980 AND subject NOT IN ('Chemistry', 'Medicine');

-- 10. Early Medicine, Late Literature
-- Medicine prize before 1910 (not incl) together with Literature prize after 2004 (incl)
SELECT yr, subject, winner FROM nobel WHERE (subject = 'Medicine' AND yr < 1910) OR (subject = 'Literature' AND yr >= 2004);

-- Harder Questions

-- 11. Umlaut - find all details of the prize won by PETER GRÜNBERG
SELECT * FROM nobel WHERE winner = 'PETER GRÜNBERG';

-- 12. Apostrophe - find all details of the prize won by EUGENE O'NEILL
SELECT * FROM nobel WHERE winner = 'EUGENE O''NEILL';

-- 13. Knights of the realm - winners, year, subject where winner starts with Sir; most recent first, then by name
SELECT winner, yr, subject FROM nobel WHERE winner LIKE 'Sir %' ORDER BY yr DESC, winner;

-- 14. Chemistry and Physics last - 1984 winners and subject ordered by subject and winner name, but list chemistry and physics last
SELECT winner, subject FROM nobel WHERE yr = 1984 ORDER BY (subject IN ('Chemistry', 'Physics')), subject, winner;
