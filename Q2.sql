-- Pearson correlation for forwards
SELECT
  (COUNT(*)*SUM(cost*goals) - SUM(cost)*SUM(goals)) /
  SQRT((COUNT(*)*SUM(cost*cost) - POWER(SUM(cost),2)) *
       (COUNT(*)*SUM(goals*goals) - POWER(SUM(goals),2))) AS pearson_corr
FROM (
  SELECT p.player_id,
         c.transfer_fee AS cost,
         COALESCE(SUM(CASE WHEN me.event_type='GOAL' THEN 1 ELSE 0 END),0) AS goals
  FROM player p
  JOIN contract c ON c.player_id = p.player_id AND c.season_id = 1
  JOIN position_dim pos ON pos.position_code = p.position_code AND pos.position_code = 'FW'
  LEFT JOIN match_event me ON me.player_id = p.player_id
  LEFT JOIN match_fixture mf ON mf.match_id = me.match_id AND mf.season_id = 1
  GROUP BY p.player_id, c.transfer_fee
) fs;