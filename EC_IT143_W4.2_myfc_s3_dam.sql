-- Q: How many players are on each team?

-- A: Let's join the player and team tables and count the players...

SELECT t.t_code AS team_code
      ,COUNT(p.pl_id) AS player_count
  FROM MyFC.dbo.tblPlayerDim AS p
  JOIN MyFC.dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
 GROUP BY t.t_code;
