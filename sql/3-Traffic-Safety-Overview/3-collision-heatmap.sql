WITH all_factors AS (
  SELECT
    timestamp,
    borough,
    latitude,
    longitude,
    unique_key,
    number_of_persons_injured,
    number_of_persons_killed,
    contributing_factor_vehicle_1 AS factor
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  UNION ALL
  SELECT timestamp, borough, latitude, longitude, unique_key,
         number_of_persons_injured, number_of_persons_killed,
         contributing_factor_vehicle_2
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  UNION ALL
  SELECT timestamp, borough, latitude, longitude, unique_key,
         number_of_persons_injured, number_of_persons_killed,
         contributing_factor_vehicle_3
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  UNION ALL
  SELECT timestamp, borough, latitude, longitude, unique_key,
         number_of_persons_injured, number_of_persons_killed,
         contributing_factor_vehicle_4
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  UNION ALL
  SELECT timestamp, borough, latitude, longitude, unique_key,
         number_of_persons_injured, number_of_persons_killed,
         contributing_factor_vehicle_5
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
),

aggregated AS (
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month,
    borough,
    CONCAT(CAST(latitude AS STRING), ',', CAST(longitude AS STRING)) AS lat_long,
    factor,
    COUNT(DISTINCT unique_key) AS total_collisions,
    SUM(number_of_persons_injured) AS total_injuries,
    SUM(number_of_persons_killed) AS total_fatalities
  FROM all_factors
  WHERE latitude IS NOT NULL
    AND longitude IS NOT NULL
    AND borough IN ('BROOKLYN', 'QUEENS', 'MANHATTAN', 'BRONX', 'STATEN ISLAND')
    AND factor IS NOT NULL
    AND factor != ''
    AND factor != 'Unspecified'
  GROUP BY year, month, borough, lat_long, factor
)

SELECT
  year,
  month,
  borough,
  lat_long,
  factor,
  total_collisions,
  total_injuries,
  total_fatalities,
  CASE
    WHEN total_fatalities > 0 AND total_injuries > 0 THEN 'Fatality + Injury'
    WHEN total_fatalities > 0 THEN 'Fatality'
    WHEN total_injuries > 0 THEN 'Injury'
    ELSE 'Collision Only'
  END AS incident_type
FROM aggregated
