DROP VIEW IF EXISTS fao_crop_item_country_year;

CREATE VIEW fao_crop_item_country_year AS
SELECT
    "Area" AS Area,
    "Year" AS Year,
    "Item" AS Item,

    MAX(CASE
        WHEN "Element" = 'Production'
        THEN "Value"
    END) AS production_tonnes,

    MAX(CASE
        WHEN "Element" = 'Area harvested'
        THEN "Value"
    END) AS area_ha

FROM fao_crops_livestock
WHERE "Element" IN ('Production', 'Area harvested')
  AND "Year" BETWEEN 1995 AND 2023
GROUP BY
    "Area",
    "Year",
    "Item"
/*Keeping only items that have both production & area harvested values to...
  avoid counting items like milk that have production values only, which...
  would effectively skew the metric (Production/Area) by inflating the numerator
**/
HAVING
    MAX(CASE WHEN "Element" = 'Production' THEN "Value" END) IS NOT NULL
AND MAX(CASE WHEN "Element" = 'Area harvested' THEN "Value" END) IS NOT NULL;