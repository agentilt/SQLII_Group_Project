SELECT s.stadium_name,
       SUM(m.attendance * m.ticket_price) AS total_revenue
FROM stadium s
JOIN match_fixture m ON m.stadium_id = s.stadium_id
WHERE m.season_id = 1
GROUP BY s.stadium_id, s.stadium_name
ORDER BY total_revenue DESC
LIMIT 3;