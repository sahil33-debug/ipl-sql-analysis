-- Total matches played
SELECT COUNT(*) as total_matches FROM matches;

-- Most matches won by each team
SELECT winner, COUNT(*) as wins 
FROM matches 
WHERE winner != '' 
GROUP BY winner 
ORDER BY wins DESC;

-- Top 10 run scorers
SELECT batter, SUM(batsman_runs) as total_runs 
FROM deliveries 
GROUP BY batter 
ORDER BY total_runs DESC 
LIMIT 10;

-- Toss decision win analysis
SELECT toss_decision, COUNT(*) as wins 
FROM matches 
WHERE winner = toss_winner 
GROUP BY toss_decision;

-- Top 10 wicket takers
SELECT bowler, COUNT(*) as wickets 
FROM deliveries 
WHERE dismissal_kind NOT IN ('run out', 'retired hurt', 'obstructing the field')
AND dismissal_kind != ''
GROUP BY bowler 
ORDER BY wickets DESC 
LIMIT 10;

-- Highest team totals ever
SELECT match_id, batting_team, SUM(total_runs) as total
FROM deliveries
GROUP BY match_id, batting_team
ORDER BY total DESC
LIMIT 10;

-- Season with most sixes
SELECT m.season, COUNT(*) as total_sixes
FROM deliveries d
JOIN matches m ON d.match_id = m.id
WHERE d.batsman_runs = 6
GROUP BY m.season
ORDER BY total_sixes DESC;