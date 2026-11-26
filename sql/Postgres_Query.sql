SELECT COUNT(*) AS row_count
FROM clean_tables;

SELECT geo,year, age_group, smoking_pct, heavy_drinking_pct
FROM clean_tables
LIMIT 10;

SELECT
  COUNT(*) FILTER (WHERE smoking_pct IS NULL) AS smoking_missing,
  COUNT(*) FILTER (WHERE heavy_drinking_pct IS NULL) AS drinking_missing
FROM clean_tables;

SELECT
  MIN(smoking_pct) AS smoking_min,
  MAX(smoking_pct) AS smoking_max,
  MIN(heavy_drinking_pct) AS drinking_min,
  MAX(heavy_drinking_pct) AS drinking_max
FROM clean_tables;

SELECT
  year,
  ROUND(AVG(smoking_pct)::numeric, 1) AS smoking_avg,
  ROUND(AVG(heavy_drinking_pct)::numeric, 1) AS drinking_avg
FROM clean_tables
WHERE geo = 'Ontario'
  AND age_group = '18 to 34 years'
GROUP BY year
ORDER BY year;

SELECT
  age_group,
  ROUND(AVG(smoking_pct)::numeric, 1) AS smoking_avg
FROM clean_tables
WHERE year = 2019
GROUP BY age_group
ORDER BY age_group;

SELECT
  age_group,
  round(AVG(heavy_drinking_pct)::numeric, 1) AS drinking_avg
FROM clean_tables
WHERE year = 2019
GROUP by age_group
ORDER BY age_group;