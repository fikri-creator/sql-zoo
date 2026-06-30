-- Tutorial 9: Self join
-- Source: https://sqlzoo.net/wiki/Self_join
-- Tables: stops(id, name), route(num, company, pos, stop)

-- 1. How many stops are in the database
SELECT COUNT(*) FROM stops;

-- 2. Find the id value for the stop 'Craiglockhart'
SELECT id FROM stops WHERE name = 'Craiglockhart';

-- 3. Give the id and the name for the stops on the '4' 'LRT' service
SELECT id, name FROM stops JOIN route ON (id = stop) WHERE num = '4' AND company = 'LRT';

-- 4. Routes and stops - number of routes that visit either London Road (149) or Craiglockhart (53)
-- Add HAVING to restrict to those with count 2
SELECT company, num, COUNT(*) FROM route WHERE stop = 149 OR stop = 53 GROUP BY company, num HAVING COUNT(*) = 2;

-- 5. Self join: services from Craiglockhart (53) to London Road
SELECT a.company, a.num, a.stop, b.stop FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) WHERE a.stop = 53 AND b.stop = 149;

-- 6. Self join by name: services between 'Craiglockhart' and 'London Road'
SELECT a.company, a.num, stopa.name, stopb.name FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) JOIN stops stopa ON (a.stop = stopa.id) JOIN stops stopb ON (b.stop = stopb.id) WHERE stopa.name = 'Craiglockhart' AND stopb.name = 'London Road';

-- 7. Using a self join: all services which connect stops 115 and 137 (Haymarket and Leith)
SELECT DISTINCT a.company, a.num FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) WHERE a.stop = 115 AND b.stop = 137;

-- 8. Services which connect stops 'Craiglockhart' and 'Tollcross'
SELECT DISTINCT a.company, a.num FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) JOIN stops stopa ON (a.stop = stopa.id) JOIN stops stopb ON (b.stop = stopb.id) WHERE stopa.name = 'Craiglockhart' AND stopb.name = 'Tollcross';

-- 9. Distinct list of stops reachable from 'Craiglockhart' by taking one bus, including 'Craiglockhart' itself, LRT only
SELECT DISTINCT stopa.name, b.company, b.num FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) JOIN stops stopa ON (a.stop = stopa.id) JOIN stops stopb ON (b.stop = stopb.id) WHERE stopa.name = 'Craiglockhart' AND b.company = 'LRT';

-- 10. Routes involving two buses from Craiglockhart to Lochend
SELECT a.num, a.company, stopc.name, d.num, d.company FROM route a JOIN route b ON (a.company = b.company AND a.num = b.num) JOIN route c ON (c.stop = b.stop) JOIN route d ON (c.company = d.company AND c.num = d.num) JOIN stops stopa ON (a.stop = stopa.id) JOIN stops stopb ON (b.stop = stopb.id) JOIN stops stopc ON (c.stop = stopc.id) JOIN stops stopd ON (d.stop = stopd.id) WHERE stopa.name = 'Craiglockhart' AND stopd.name = 'Lochend' AND stopc.name <> 'Craiglockhart' AND stopc.name <> 'Lochend';
