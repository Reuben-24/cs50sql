-- Correlation of staff rated exemplary and graduation rate?
SELECT "districts"."name", AVG("graduated"), "exemplary"
FROM "districts"
JOIN "schools" ON "districts"."id" = "schools"."district_id"
JOIN "graduation_rates" ON "schools"."id" = "graduation_rates"."school_id"
JOIN "staff_evaluations" ON "districts"."id" = "staff_evaluations"."district_id"
GROUP BY "districts"."name"
ORDER BY AVG("graduated") DESC, "exemplary" DESC
LIMIT 10;
