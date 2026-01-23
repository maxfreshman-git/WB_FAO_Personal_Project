DROP VIEW IF EXISTS fao_pest_country_year;

CREATE VIEW fao_pest_country_year AS
SELECT
    "Area" AS Area,
    "Year" AS Year,

    MAX("Value") AS pest_total_tonnes
FROM fao_pesticides
WHERE "Item" = 'Pesticides (total)'
  AND "Element" = 'Agricultural Use'
  AND "Year" BETWEEN 1995 AND 2023
GROUP BY
    "Area",
    "Year";
    
    