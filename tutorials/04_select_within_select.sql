-- Tutorial 4: SELECT within SELECT
-- Source: https://sqlzoo.net/wiki/SELECT_within_SELECT_Tutorial
-- Table: world(name, continent, area, population, gdp)

-- 1. Bigger than Russia - list each country name where the population is larger than that of 'Russia'
SELECT name FROM world WHERE population > (SELECT population FROM world WHERE name = 'Russia');

-- 2. Richer than UK - countries in Europe with per capita GDP greater than 'United Kingdom'
SELECT name FROM world WHERE continent = 'Europe' AND gdp / population > (SELECT gdp / population FROM world WHERE name = 'United Kingdom');

-- 3. Neighbours of Argentina and Australia
-- Name and continent of countries in continents containing either Argentina or Australia, order by name
SELECT name, continent FROM world WHERE continent IN (SELECT continent FROM world WHERE name IN ('Argentina', 'Australia')) ORDER BY name;

-- 4. Between Canada and Poland - country with population more than UK but less than Germany, show name and population
SELECT name, population FROM world WHERE population > (SELECT population FROM world WHERE name = 'United Kingdom') AND population < (SELECT population FROM world WHERE name = 'Germany');

-- 5. Percentages of Germany - name and population of each country in Europe; population as % of Germany's
SELECT name, CONCAT(ROUND(population / (SELECT population FROM world WHERE name = 'Germany') * 100, 0), '%') AS percentage FROM world WHERE continent = 'Europe';

-- 6. Bigger than every country in Europe - countries with GDP greater than every country in Europe
SELECT name FROM world WHERE gdp > ALL(SELECT gdp FROM world WHERE continent = 'Europe' AND gdp > 0);

-- 7. Largest in each continent - find largest country (by area) in each continent
SELECT continent, name, area FROM world x WHERE area >= ALL(SELECT area FROM world y WHERE y.continent = x.continent AND area > 0);

-- 8. First country of each continent (alphabetically)
SELECT continent, name FROM world x WHERE name <= ALL(SELECT name FROM world y WHERE y.continent = x.continent);

-- 9. Difficult: continents where all countries have population <= 25000000; find names of those countries
SELECT name, continent, population FROM world x WHERE population <= ALL(SELECT population FROM world y WHERE y.continent = x.continent AND population <= 25000000) AND continent IN (SELECT continent FROM world z WHERE 25000000 >= ALL(SELECT population FROM world w WHERE w.continent = z.continent AND population > 0));

-- 10. Three time bigger - countries whose population is more than 3x that of all of their neighbours (in the same continent)
SELECT name, continent FROM world x WHERE population > ALL(SELECT population * 3 FROM world y WHERE y.continent = x.continent AND y.name <> x.name);
