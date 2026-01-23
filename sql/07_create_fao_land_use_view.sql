DROP VIEW IF EXISTS fao_land_country_year;

CREATE VIEW fao_land_country_year AS
SELECT
    "Area" AS Area,
    "Year" AS Year,

    MAX(CASE
        WHEN "Item" = 'Agricultural land'
         AND "Element" = 'Area'
        THEN "Value"
    END) AS ag_land_1000ha,

    MAX(CASE
        WHEN "Item" = 'Arable land'
         AND "Element" = 'Area'
        THEN "Value"
    END) AS arable_land_1000ha,

    MAX(CASE
        WHEN "Item" = 'Cropland'
         AND "Element" = 'Area'
        THEN "Value"
    END) AS cropland_1000ha

FROM fao_land_use
WHERE "Year" BETWEEN 1995 AND 2023
  AND "Item" IN ('Agricultural land', 'Arable land', 'Cropland')
  AND "Element" = 'Area'
GROUP BY
    "Area",
    "Year";

