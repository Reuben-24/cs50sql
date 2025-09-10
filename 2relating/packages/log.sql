
-- *** The Lost Letter ***
-- get id of from address (900 Somerville Avenue)
SELECT id FROM "addresses" WHERE "address" = "900 Somerville Avenue";

-- get id to addresses of package from this address
SELECT "to_address_id"  FROM "packages" WHERE "from_address_id" = (
    SELECT id FROM "addresses" WHERE "address" = "900 Somerville Avenue"
);

-- get addresses of these addresses ids
SELECT "address" FROM "addresses" WHERE "id" IN (
    SELECT "to_address_id"  FROM "packages" WHERE "from_address_id" = (
        SELECT id FROM "addresses" WHERE "address" = "900 Somerville Avenue"
    )
);

-- looks like there is typo in address name "2 Finnigan Street"
-- get package id for package with to and for address
SELECT "id" FROM "packages" WHERE "from_address_id" = (
    SELECT id FROM "addresses" WHERE "address" = "900 Somerville Avenue")
    AND "to_address_id" = (
    SELECT id FROM "addresses" WHERE "address" = "2 Finnigan Street");

-- get type of address at "2 Finnigan Street"
SELECT "type" FROM "addresses" WHERE "address" = "2 Finnigan Street";


-- *** The Devious Delivery ***
-- look for packages without a from address
SELECT * FROM "packages" WHERE "from_address_id" IS NULL;

-- only 1 - look at scans which correspond to this package
SELECT * FROM "scans" WHERE "package_id" = (
    SELECT "id" FROM "packages" WHERE "from_address_id" IS NULL
);

-- get contents of this package
SELECT "contents" FROM "packages" WHERE "from_address_id" IS NULL;
-- Duck debugger

-- get type of address of the drop scan for this package
SELECT "type" FROM "addresses" WHERE "id" = (
    SELECT "address_id" FROM "scans" WHERE "action" = "Drop" AND "package_id" = (
        SELECT "id" FROM "packages" WHERE "from_address_id" IS NULL
    )
);
-- Police Station


-- *** The Forgotten Gift ***
-- sent to address: 728 Maple Place
-- about 2 weeks ago
-- send from 109 Tileston Street

-- try from and to address
SELECT * FROM "packages" WHERE "from_address_id" = (
    SELECT "id" FROM "addresses" WHERE "address" = "109 Tileston Street"
) AND "to_address_id" = (
    SELECT "id" FROM "addresses" WHERE "address" = "728 Maple Place"
);

-- bingo - 1 result - contents are Flowers

-- who has the gift? - drivers? - investigate scans for this pack
SELECT * FROM "scans" WHERE "package_id" = (
    SELECT "id" FROM "packages" WHERE "from_address_id" = (
        SELECT "id" FROM "addresses" WHERE "address" = '109 Tileston Street'
    ) AND "to_address_id" = (
        SELECT "id" FROM "addresses" WHERE "address" = '728 Maple Place'
    )
);
-- was picked dropped and picked by driver

-- get driver of latest pick - try using joins
SELECT "d"."name"
FROM "drivers" "d"
JOIN "scans" "s" ON "d"."id" = "s"."driver_id"
JOIN "packages" "p" ON "s"."package_id" = "p"."id"
JOIN "addresses" "a_from" ON "p"."from_address_id" = "a_from"."id"
JOIN "addresses" "a_to" ON "p"."to_address_id" = "a_to"."id"
WHERE "a_from"."address" = '109 Tileston Street'
    AND "a_to"."address" = '728 Maple Place'
    AND "s"."action" = 'Pick'
    ORDER BY "s"."timestamp" DESC LIMIT 1;
-- driver is Mikel, presumable they have package
