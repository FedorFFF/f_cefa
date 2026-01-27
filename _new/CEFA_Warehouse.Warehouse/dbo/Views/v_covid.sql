-- Auto Generated (Do not modify) 45D3ADBC682ED2F185A30FA7092A1FBBBD323DAE0ADAFE42A4782B196B6F67D2
- Auto Generated (Do not modify) 45D3ADBC682ED2F185A30FA7092A1FBBBD323DAE0ADAFE42A4782B196B6F67D2
CREATE   VIEW v_covid AS
SELECT 
id, updated, confirmed, confirmed_change, deaths, iso2, iso3, country_region, admin_region_1, load_time
--FROM covid
FROM covid_optimized;