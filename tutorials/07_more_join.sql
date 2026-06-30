-- Tutorial 7: More JOIN operations
-- Source: https://sqlzoo.net/wiki/More_JOIN_operations
-- Tables: movie(id, title, yr, director, budget, gross), actor(id, name), casting(movieid, actorid, ord)

-- 1. 1962 movies - films where yr is 1962 and budget is over 2000000, show id, title
SELECT id, title FROM movie WHERE yr = 1962 AND budget > 2000000;

-- 2. When was Citizen Kane released?
SELECT yr FROM movie WHERE title = 'Citizen Kane';

-- 3. Star Trek movies - all of the Star Trek movies, include id, title and yr, ordered by year
SELECT id, title, yr FROM movie WHERE title LIKE 'Star Trek%' ORDER BY yr;

-- 4. id for actor Glenn Close
SELECT id FROM actor WHERE name = 'Glenn Close';

-- 5. id for Casablanca - id of the 1942 film 'Casablanca'
SELECT id FROM movie WHERE title = 'Casablanca' AND yr = 1942;

-- 6. Cast list for Casablanca - obtain the cast list for 1942's 'Casablanca'
SELECT name FROM actor JOIN casting ON (id = actorid) WHERE movieid = (SELECT id FROM movie WHERE title = 'Casablanca' AND yr = 1942);

-- 7. Alien cast list - obtain the cast list for the film 'Alien'
SELECT name FROM actor JOIN casting ON (id = actorid) WHERE movieid = (SELECT id FROM movie WHERE title = 'Alien');

-- 8. Harrison Ford movies - list the films in which 'Harrison Ford' has appeared
SELECT title FROM movie JOIN casting ON (id = movieid) WHERE actorid = (SELECT id FROM actor WHERE name = 'Harrison Ford');

-- 9. Harrison Ford as a supporting actor - films where Harrison Ford has appeared but not in starring role
SELECT title FROM movie JOIN casting ON (id = movieid) WHERE actorid = (SELECT id FROM actor WHERE name = 'Harrison Ford') AND ord <> 1;

-- 10. Lead actors in 1962 movies - films together with the leading star for all 1962 films
SELECT title, name FROM movie JOIN casting ON (id = movieid) JOIN actor ON (actorid = actor.id) WHERE yr = 1962 AND ord = 1;

-- Harder Questions

-- 11. Busy years for Rock Hudson - year and number of movies he made each year, for any year in which he made more than 2
SELECT yr, COUNT(title) FROM movie JOIN casting ON (movie.id = movieid) JOIN actor ON (actorid = actor.id) WHERE name = 'Rock Hudson' GROUP BY yr HAVING COUNT(title) > 2;

-- 12. Lead actor in Julie Andrews movies - film title and leading actor for films Julie Andrews played in
SELECT title, name FROM movie JOIN casting ON (id = movieid) JOIN actor ON (actorid = actor.id) WHERE ord = 1 AND movieid IN (SELECT movieid FROM casting WHERE actorid IN (SELECT id FROM actor WHERE name = 'Julie Andrews'));

-- 13. Actors with 15 leading roles - actors who've had at least 15 starring roles, alphabetical order
SELECT name FROM actor JOIN casting ON (id = actorid) WHERE ord = 1 GROUP BY name HAVING COUNT(*) >= 15 ORDER BY name;

-- 14. Released in the year 1978 - films released in 1978, ordered by number of actors in the cast, then by title
SELECT title, COUNT(actorid) FROM movie JOIN casting ON (id = movieid) WHERE yr = 1978 GROUP BY title ORDER BY COUNT(actorid) DESC, title;

-- 15. With 'Art Garfunkel' - all the people who have worked with 'Art Garfunkel'
SELECT DISTINCT name FROM actor JOIN casting ON (id = actorid) WHERE movieid IN (SELECT movieid FROM casting WHERE actorid = (SELECT id FROM actor WHERE name = 'Art Garfunkel')) AND name <> 'Art Garfunkel';
