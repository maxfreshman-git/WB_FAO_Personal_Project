DROP VIEW IF EXISTS fao_fert_country_year;

CREATE VIEW fao_fert_country_year AS
SELECT
    "Area" AS Area,
    "Year" AS Year,

    SUM("Value") AS fert_total_tonnes
FROM fao_fertilizers
WHERE "Item" IN (
        'Nutrient nitrogen N (total)',
        'Nutrient phosphate P2O5 (total)',
        'Nutrient potash K2O (total)'
    )
  AND "Element" = 'Agricultural Use'
  AND "Year" BETWEEN 1995 AND 2023
GROUP BY
    "Area",
    "Year";
    
    
    
    