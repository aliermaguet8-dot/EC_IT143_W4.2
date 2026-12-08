-- Q: How many players are on each team?

-- A: Let's join the player and team tables and count the players...

SELECT v.team_code
      ,v.player_count
      INTO dbo.t_myfc_players_per_team
  FROM dbo.v_myfc_players_per_team_load AS v;
