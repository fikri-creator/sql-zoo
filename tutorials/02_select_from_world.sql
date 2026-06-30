-- Tutorial 2: SELECT from WORLD
-- Source: https://sqlzoo.net/wiki/SELECT_from_WORLD_Tutorial
-- Table: world(name, continent, area, population, gdp, capital, ...)

-- 1. Introduction - show name, continent and population of all countries
SELECT name, continent, population FROM world;

-- 2. Large Countries - show the name for the countries that have a population of at least 200 million
SELECT name FROM world WHERE population >= 200000000;

-- 3. Per capita GDP - give the name and the per capita GDP for those countries with a population of at least 200 million
SELECT name, gdp / population AS per_capita_gdp FROM world WHERE population >= 200000000;

-- 4. South America In millions - show the name and population in millions for the countries of the continent 'South America'
SELECT name, population / 1000000 FROM world WHERE continent = 'South America';

-- 5. France, Germany, Italy - show the name and population for France, Germany, Italy
SELECT name, population FROM world WHERE name IN ('France', 'Germany', 'Italy');

-- 6. United - show the countries which have a name that includes the word 'United'
SELECT name FROM world WHERE name LIKE '%United%';

-- 7. Two ways to be big - show countries that are big by area or big by population
SELECT name, population, area FROM world WHERE area > 3000000 OR population > 250000000;

-- 8. One or the other (but not both) - XOR
SELECT name, population, area FROM world WHERE (area > 3000000 AND population <= 250000000) OR (area <= 3000000 AND population > 250000000);

-- 9. Rounding - South America: name, population in millions, GDP in billions (2 decimal places)
SELECT name, ROUND(population / 1000000, 2), ROUND(gdp / 1000000000, 2) FROM world WHERE continent = 'South America';

-- 10. Trillion dollar economies - show name and per-capita GDP for countries with GDP >= 1 trillion, rounded to nearest 1000
SELECT name, ROUND(gdp / population, -3) AS per_capita_gdp FROM world WHERE gdp >= 1000000000000;

-- 11. Name and capital have the same length
SELECT name, capital FROM world WHERE LENGTH(name) = LENGTH(capital);

-- 12. Matching name and capital - first letters of name and capital match (not the same word)
SELECT name, capital FROM world WHERE LEFT(name, 1) = LEFT(capital, 1) AND name <> capital;

-- 13. All the vowels - find the country that has all the vowels and no spaces in its name
SELECT name FROM world WHERE name LIKE '%a%' AND name LIKE '%e%' AND name LIKE '%i%' AND name LIKE '%o%' AND name LIKE '%u%' AND name NOT LIKE '% %';
