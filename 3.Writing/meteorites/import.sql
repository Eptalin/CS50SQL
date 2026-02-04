-- Create temp table to import into
CREATE TABLE meteorites_temp (
    "name" TEXT,
    "id" INTEGER,
    "nametype" TEXT,
    "class" TEXT,
    "mass" REAL,
    "discovery" TEXT CHECK("discovery" IN ("Found", "Fell")),
    "year" INTEGER,
    "lat" REAL,
    "long" REAL
);

.import --csv --skip 1 meteorites.csv meteorites_temp

-- Change blank entries to NULL
UPDATE meteorites_temp
SET mass = NULL WHERE mass = '';
UPDATE meteorites_temp
SET year = NULL WHERE year = '';
UPDATE meteorites_temp
SET lat = NULL WHERE lat = '';
UPDATE meteorites_temp
SET long = NULL WHERE long = '';

-- Round decimals to two decimal places
UPDATE meteorites_temp
SET mass = ROUND(mass, 2);
UPDATE meteorites_temp
SET lat = ROUND(lat, 2);
UPDATE meteorites_temp
SET long = ROUND(long, 2);

-- Remove entries with nametype 'Relict'
DELETE FROM meteorites_temp
WHERE nametype = 'Relict';

-- Create table to insert cleaned data into
CREATE TABLE meteorites (
    "id" INTEGER,
    "name" TEXT,
    "class" TEXT,
    "mass" REAL,
    "discovery" TEXT CHECK("discovery" IN ("Found", "Fell")),
    "year" INTEGER,
    "lat" REAL,
    "long" REAL,
    PRIMARY KEY("id")
);

-- Move cleaned entries into meteorites table in correct order
INSERT INTO meteorites (name, class, mass, discovery, year, lat, long)
SELECT name, class, mass, discovery, year, lat, long FROM meteorites_temp
ORDER BY year, name;

-- Drop temp table
DROP TABLE meteorites_temp;
