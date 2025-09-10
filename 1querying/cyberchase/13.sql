/* write a SQL query to count the episodes in season 7 who's topic is math related */
SELECT COUNT(*) FROM "episodes" WHERE "season" = 7 AND "topic" LIKE '%math%';
