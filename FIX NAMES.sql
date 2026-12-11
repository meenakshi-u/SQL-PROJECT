CREATE TABLE NAME (NAMES VARCHAR(200))

INSERT INTO "public"."name" VALUES ('rAVI kUMAR'),
('priya sharma'),
('amit PATEL'),
('NEHA gupta')

SELECT * FROM "name"

--FIX NAMES
SELECT INITCAP("names") AS FIXED_NAMES
FROM "name"

UPDATE "name"
SET "names"= INITCAP("names")