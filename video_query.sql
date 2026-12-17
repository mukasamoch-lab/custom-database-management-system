SELECT p.name AS player, t.name AS team, p.points
FROM Players p JOIN Teams t ON p.team_id = t.id
WHERE p.points >= 15
ORDER BY p.points DESC;