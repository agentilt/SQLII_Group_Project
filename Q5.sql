SELECT p.full_name,
       SUM(CASE WHEN me.event_type='GOAL' THEN 1 ELSE 0 END) AS goals,
       SUM(CASE WHEN me.event_type='ASSIST' THEN 1 ELSE 0 END) AS assists,
       SUM(CASE WHEN me.event_type IN ('GOAL','ASSIST') THEN 1 ELSE 0 END) AS total_contrib
FROM match_event me
JOIN match_fixture mf ON mf.match_id = me.match_id AND mf.season_id = 1
JOIN player p ON p.player_id = me.player_id
GROUP BY p.player_id, p.full_name
ORDER BY total_contrib DESC, goals DESC
LIMIT 5;