DROP VIEW IF EXISTS fao_country_year_yield;

CREATE VIEW fao_country_year_yield AS
SELECT
    Area,
    Year,
    SUM(production_tonnes) AS total_crop_production_t,
    SUM(area_ha)           AS total_crop_area_ha,
    CASE
        WHEN SUM(area_ha) > 0
        THEN SUM(production_tonnes) * 1.0 / SUM(area_ha)
        ELSE NULL
    END AS avg_yield_t_per_ha
FROM fao_crop_item_country_year
GROUP BY
    Area,
    Year;

