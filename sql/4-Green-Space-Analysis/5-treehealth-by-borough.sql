SELECT
  boroname AS borough,
  -- Convert empty health to 'Stump/Dead'
  CASE 
    WHEN TRIM(health) = '' THEN 'Stump/Dead'
    ELSE health
  END AS health_status,
  COUNT(*) AS tree_count
FROM `bigquery-public-data.new_york.tree_census_2015`
GROUP BY borough, health_status
ORDER BY borough, health_status;
