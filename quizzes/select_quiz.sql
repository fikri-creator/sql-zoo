-- Quiz: SELECT Quiz (Tutorial 0)
-- Source: https://sqlzoo.net/wiki/SELECT_Quiz

-- 1. Select the code which produces the table with name and population for
--    Bahrain (1234571), Swaziland (1220000), Timor-Leste (1066409)
SELECT name, population FROM world
 WHERE population BETWEEN 1000000 AND 1250000;

-- 2. Result from: SELECT name, population FROM world WHERE name LIKE "Al%"
-- Albania | 3200000
-- Algeria | 32900000

-- 3. Code which shows the countries that end in A or L
SELECT name FROM world WHERE name LIKE '%a' OR name LIKE '%l';

-- 4. Result from: SELECT name, length(name) FROM world WHERE length(name)=5 and region='Europe'
-- Italy | 5
-- Malta | 5
-- Spain | 5

-- 5. Result from: SELECT name, area*2 FROM world WHERE population = 64000
-- Andorra | 936

-- 6. Code that would show countries with area larger than 50000 and population smaller than 10000000
SELECT name, area, population
  FROM world
 WHERE area > 50000 AND population < 10000000;

-- 7. Code that shows population density of China, Australia, Nigeria and France
SELECT name, population/area
  FROM world
 WHERE name IN ('China', 'Nigeria', 'France', 'Australia');
