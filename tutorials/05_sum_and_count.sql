-- Tutorial 5: SUM and COUNT
-- Source: https://sqlzoo.net/wiki/SUM_and_COUNT
-- Table: world(name, continent, area, population, gdp)

-- 1. Total world population
SELECT SUM(population) FROM world;

-- 2. List of continents - list all the continents just once each
SELECT DISTINCT continent FROM world;

-- 3. GDP of Africa - give the total GDP of Africa
SELECT SUM(gdp) FROM world WHERE continent = 'Africa';

-- 4. Count the big countries - how many countries have an area of at least 1000000
SELECT COUNT(*) FROM world WHERE area >= 1000000;

-- 5. Baltic states population - total population of ('Estonia', 'Latvia', 'Lithuania')
SELECT SUM(population) FROM world WHERE name IN ('Estonia', 'Latvia', 'Lithuania');

-- 6. Counting the countries of each continent - for each continent show continent and number of countries
SELECT continent, COUNT(*) FROM world GROUP BY continent;

-- 7. Counting big countries in each continent - number of countries with populations of at least 10 million
SELECT continent, COUNT(*) FROM world WHERE population >= 10000000 GROUP BY continent;

-- 8. Counting big continents - list the continents that have a total population of at least 100 million
SELECT continent FROM world GROUP BY continent HAVING SUM(population) >= 100000000;
