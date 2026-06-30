-- Quiz: BBC QUIZ (Tutorial 2)
-- Source: https://sqlzoo.net/wiki/BBC_QUIZ

-- 1. Select the code which gives the name of countries beginning with U
SELECT name FROM world WHERE name LIKE 'U%';

-- 2. Select the code which shows just the population of United Kingdom
SELECT population FROM world WHERE name = 'United Kingdom';

-- 3. Problem with this SQL code: SELECT continent FROM world WHERE 'name' = 'France'
-- 'name' should be name (column name should not be in quotes)

-- 4. Result from: SELECT name, population / 10 FROM world WHERE population < 10000
-- Andorra  | 6400
-- Nauru    | 990

-- 5. Code that reveals name and population of countries in Europe and Asia
SELECT name, population FROM world WHERE continent IN ('Europe', 'Asia');

-- 6. Code which would give two rows
SELECT name FROM world WHERE name IN ('Cuba', 'Togo');

-- 7. Result from: SELECT name FROM world WHERE continent = 'South America' AND population > 40000000
-- Brazil
-- Colombia
