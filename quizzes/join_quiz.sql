-- Quiz: JOIN QUIZ (Tutorial 6)
-- Source: https://sqlzoo.net/wiki/JOIN_Quiz

-- 1. JOIN condition to use to find stadium where player 'Dimitris Salpingidis' scored
-- game JOIN goal ON (id = matchid)

-- 2. List of column names that may be used in SELECT line when JOINing goal and eteam
-- matchid, teamid, player, gtime, id, teamname, coach

-- 3. Code which shows players, their team and the amount of goals they scored against Greece (GRE)
SELECT player, teamid, COUNT(*) FROM game JOIN goal ON matchid = id
 WHERE (team1 = "GRE" OR team2 = "GRE")
   AND teamid != 'GRE'
 GROUP BY player, teamid;

-- 4. Result from: SELECT DISTINCT teamid, mdate FROM goal JOIN game on (matchid=id) WHERE mdate = '9 June 2012'
-- DEN  | 9 June 2012
-- GER  | 9 June 2012

-- 5. Code which would show the player and their team for those who have scored against Poland (POL) in National Stadium, Warsaw
SELECT DISTINCT player, teamid FROM game JOIN goal ON matchid = id
 WHERE stadium = 'National Stadium, Warsaw'
   AND (team1 = 'POL' OR team2 = 'POL')
   AND teamid != 'POL';

-- 6. Code which shows the player, their team and the time they scored, for players who have played in Stadion Miejski (Wroclaw) but not against Italy (ITA)
SELECT DISTINCT player, teamid, gtime FROM game JOIN goal ON matchid = id
 WHERE stadium = 'Stadion Miejski (Wroclaw)'
   AND ((teamid = team2 AND team1 != 'ITA') OR (teamid = team1 AND team2 != 'ITA'));

-- 7. Result from: SELECT teamname, COUNT(*) FROM eteam JOIN goal ON teamid = id GROUP BY teamname HAVING COUNT(*) < 3
-- Netherlands       | 2
-- Poland            | 2
-- Republic of Ireland | 1
-- Ukraine           | 2
