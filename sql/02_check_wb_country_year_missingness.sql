SELECT
    year,
    COUNT(*)                       AS n_rows,
    SUM(pop_total IS NULL)         AS n_pop_missing,
    SUM(agr_va_pct_gdp IS NULL)    AS n_agr_missing,
    SUM(gdp_per_capita IS NULL)    AS n_gdp_missing
FROM wb_country_year
GROUP BY year
ORDER BY year;