SELECT "users"."username"
FROM "users"
JOIN "messages" ON "users"."id" = "messages"."to_user_id"
GROUP BY "users"."username"
ORDER BY COUNT("to_user_id") DESC
LIMIT 1;
