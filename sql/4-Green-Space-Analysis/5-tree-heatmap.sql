WITH tree_health AS (
  SELECT
    latitude,
    longitude,
    boroname,
    CASE 
      WHEN TRIM(health) = '' THEN 'Unhealthy'
      WHEN health IN ('Poor', 'Stump') THEN 'Unhealthy'
      ELSE 'Healthy'
    END AS health_category
  FROM `bigquery-public-data.new_york.tree_census_2015`
  WHERE latitude IS NOT NULL AND longitude IS NOT NULL
)
SELECT
  CONCAT(CAST(latitude AS STRING), ',', CAST(longitude AS STRING)) AS location,
  boroname AS borough,
  health_category,
  COUNT(*) AS tree_count
FROM tree_health
GROUP BY location, boroname, health_category;