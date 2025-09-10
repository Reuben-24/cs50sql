WITH "lovelytrust487_friends" AS (
    SELECT "friend_id"
    FROM "friends"
    WHERE "user_id" = (
        SELECT "id"
        FROM "users"
        WHERE "username" = 'lovelytrust487'
    )
),
"exceptionalinspiration482_friends" AS (
    SELECT "friend_id"
    FROM "friends"
    WHERE "user_id" = (
        SELECT "id"
        FROM "users"
        WHERE "username" = 'exceptionalinspiration482'
    )
)

SELECT * FROM "lovelytrust487_friends"
INTERSECT
SELECT * FROM "exceptionalinspiration482_friends";
