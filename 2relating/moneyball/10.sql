SELECT "first_name", "last_name", "salary", "HR", "performances"."year"
FROM players
JOIN performances ON players.id = performances.player_id
JOIN salaries ON salaries.year = performances.year
    AND players.id = salaries.player_id
ORDER BY players.id ASC, performances.year DESC, HR DESC, salary DESC;
