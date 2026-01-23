DROP VIEW IF EXISTS master_country_year;

CREATE VIEW master_country_year AS
SELECT
    -- Keys
    wb.Area          AS Area,
    wb.Country_Code  AS Country_Code,
    wb.Year          AS Year,

    -- WB
    wb.pop_total,
    wb.agr_va_pct_gdp,
    wb.gdp_per_capita,

    -- FAO land
    land.ag_land_1000ha,
    land.arable_land_1000ha,
    land.cropland_1000ha,

    -- FAO fert pest
    fert.fert_total_tonnes,
    pest.pest_total_tonnes,

    -- FAO crop prod/yield
    y.total_crop_production_t,
    y.total_crop_area_ha,
    y.avg_yield_t_per_ha

FROM wb_country_year AS wb
LEFT JOIN fao_land_country_year AS land
    ON wb.Area = land.Area
   AND wb.Year = land.Year
LEFT JOIN fao_fert_country_year AS fert
    ON wb.Area = fert.Area
   AND wb.Year = fert.Year
LEFT JOIN fao_pest_country_year AS pest
    ON wb.Area = pest.Area
   AND wb.Year = pest.Year
LEFT JOIN fao_country_year_yield AS y
    ON wb.Area = y.Area
   AND wb.Year = y.Year
WHERE wb.Year BETWEEN 1995 AND 2023;
