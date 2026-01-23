SELECT
    COUNT(*) AS n_rows,

    SUM(pop_total IS NULL)              AS n_missing_pop_total,
    SUM(gdp_per_capita IS NULL)         AS n_missing_gdp_per_capita,
    SUM(agr_va_pct_gdp IS NULL)         AS n_missing_agr_va_pct_gdp,

    SUM(ag_land_1000ha IS NULL)         AS n_missing_ag_land_1000ha,
    SUM(arable_land_1000ha IS NULL)     AS n_missing_arable_land_1000ha,
    SUM(cropland_1000ha IS NULL)        AS n_missing_cropland_1000ha,

    SUM(fert_total_tonnes IS NULL)      AS n_missing_fert_total_tonnes,
    SUM(pest_total_tonnes IS NULL)      AS n_missing_pest_total_tonnes,

    SUM(total_crop_production_t IS NULL) AS n_missing_total_crop_production_t,
    SUM(total_crop_area_ha IS NULL)      AS n_missing_total_crop_area_ha,
    SUM(avg_yield_t_per_ha IS NULL)      AS n_missing_avg_yield_t_per_ha

FROM master_country_year;
