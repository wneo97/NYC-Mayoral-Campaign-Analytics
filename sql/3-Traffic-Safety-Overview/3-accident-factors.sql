WITH all_factors AS (
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    contributing_factor_vehicle_1 AS factor
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`

  UNION ALL
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    contributing_factor_vehicle_2
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`

  UNION ALL
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    contributing_factor_vehicle_3
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`

  UNION ALL
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    contributing_factor_vehicle_4
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`

  UNION ALL
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    contributing_factor_vehicle_5
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
)

SELECT
  year,
  month,
  borough,
  factor,
  COUNT(*) AS occurrences
FROM all_factors
WHERE factor IS NOT NULL
  AND factor != ''
  AND factor != 'Unspecified'
  AND borough != '' 
  AND borough IS NOT NULL
GROUP BY year, month, borough, factor
