SELECT first_name, last_name
FROM players
JOIN performances ON players.id = performances.player_id
JOIN salaries ON players.id = salaries.player_id AND performances.year = salaries.year
WHERE performances.year = 2001
    AND H > 0
ORDER BY (salary / H) ASC, first_name, last_name
LIMIT 10
INNER JOIN
SELECT first_name, last_name
FROM players
JOIN performances ON players.id = performances.player_id
JOIN salaries ON players.id = salaries.player_id AND performances.year = salaries.year
WHERE performances.year = 2001
    AND RBI > 0
ORDER BY (salary / RBI) ASC, first_name, last_name
LIMIT 10;
