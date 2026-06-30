-- Tutorial 6: The JOIN operation
-- Source: https://sqlzoo.net/wiki/The_JOIN_operation
-- Tables: game(id, mdate, stadium, team1, team2), goal(matchid, teamid, player, gtime), eteam(id, teamname, coach)

-- 1. Bender goals - show the matchid and player name for all goals scored by Germany (teamid='GER')
SELECT matchid, player FROM goal WHERE teamid = 'GER';

-- 2. Team names - show id, stadium, team1, team2 for just game 1012
SELECT id, stadium, team1, team2 FROM game WHERE id = 1012;

-- 3. JOIN - show the player, teamid, stadium and mdate for every German goal
SELECT player, teamid, stadium, mdate FROM game JOIN goal ON (id = matchid) WHERE teamid = 'GER';

-- 4. Mario goals - team1, team2 and player for every goal scored by player called Mario
SELECT team1, team2, player FROM game JOIN goal ON (id = matchid) WHERE player LIKE 'Mario%';

-- 5. Early goals - player, teamid, coach, gtime for all goals scored in the first 10 minutes
SELECT player, teamid, coach, gtime FROM goal JOIN eteam ON (id = teamid) WHERE gtime <= 10;

-- 6. Fernando Santos - dates of matches and name of team where Fernando Santos was team1 coach
SELECT mdate, teamname FROM game JOIN eteam ON (team1 = eteam.id) WHERE coach = 'Fernando Santos';

-- 7. Games in Warsaw - player for every goal scored in a game where the stadium was 'National Stadium, Warsaw'
SELECT player FROM game JOIN goal ON (id = matchid) WHERE stadium = 'National Stadium, Warsaw';

-- More difficult questions

-- 8. Who scored against Germany - all players who scored a goal against Germany
SELECT DISTINCT player FROM game JOIN goal ON (matchid = id) WHERE (team1 = 'GER' OR team2 = 'GER') AND teamid <> 'GER';

-- 9. Total goals scored - teamname and total number of goals scored
SELECT teamname, COUNT(*) FROM eteam JOIN goal ON (id = teamid) GROUP BY teamname ORDER BY teamname;

-- 10. Goals by stadium - stadium and the number of goals scored in each stadium
SELECT stadium, COUNT(*) FROM game JOIN goal ON (id = matchid) GROUP BY stadium;

-- 11. Poland's games - for every match involving 'POL', show matchid, date and the number of goals scored
SELECT matchid, mdate, COUNT(*) FROM game JOIN goal ON (matchid = id) WHERE (team1 = 'POL' OR team2 = 'POL') GROUP BY matchid, mdate;

-- 12. Germany scores - for every match where 'GER' scored, show matchid, match date and the number of goals scored by GER
SELECT matchid, mdate, COUNT(*) FROM game JOIN goal ON (matchid = id) WHERE teamid = 'GER' GROUP BY matchid, mdate;

-- 13. All scores - list every match involving the ENG team, show the number goals scored by each team
SELECT mdate, team1, SUM(CASE WHEN teamid = team1 THEN 1 ELSE 0 END) AS score1, team2, SUM(CASE WHEN teamid = team2 THEN 1 ELSE 0 END) AS score2 FROM game LEFT JOIN goal ON (id = matchid) WHERE team1 = 'ENG' OR team2 = 'ENG' GROUP BY mdate, matchid, team1, team2 ORDER BY mdate, matchid, team1, team2;
