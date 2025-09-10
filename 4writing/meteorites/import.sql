-- import csv file into temp table
.import --csv meteorites.csv temp

-- clean up data
-- remove any empty values
UPDATE "temp"
SET
    "mass" = CASE WHEN "mass" = '' THEN NULL ELSE "mass" END,
    "year" = CASE WHEN "year" = '' THEN NULL ELSE "year" END,
    "lat" = CASE WHEN "lat" = '' THEN NULL ELSE "lat" END,
    "long" = CASE WHEN "long" = '' THEN NULL ELSE "long" END;

-- round decimal vales to to places
UPDATE "temp"
SET
    "mass" = ROUND("mass", 2),
    "lat" = ROUND("lat", 2),
    "long" = ROUND("long", 2);

-- delete rows for meteorites who are relict
DELETE FROM "temp"
WHERE "nametype" = 'Relict';

-- create new table to insert into
CREATE TABLE "meteorites" (
    "id" INTEGER,
    "name" TEXT,
    "class" TEXT,
    "mass" REAL,
    "discovery" TEXT CHECK("discovery" IN ('Fell', 'Found')),
    "year" INTEGER,
    "lat" NUMERIC,
    "long" NUMERIC,
    PRIMARY KEY("id")
);

-- insert data into meteorites table
INSERT INTO "meteorites" (
    "name",
    "class",
    "mass",
    "discovery",
    "year",
    "lat",
    "long"
)
SELECT
    "name",
    "class",
    "mass",
    "discovery",
    "year",
    "lat",
    "long"
FROM "temp"
-- sort accordingly
ORDER BY "year" ASC, "name";

-- drop temp table
DROP TABLE "temp";
