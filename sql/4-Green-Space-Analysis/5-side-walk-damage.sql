SELECT
  boroname AS borough,
  COUNT(*) AS total_trees,
  SUM(CASE WHEN sidewalk = 'Damage' THEN 1 ELSE 0 END) AS trees_causing_sidewalk_damage,
  SUM(CASE WHEN sidewalk = 'Damage' THEN 1 ELSE 0 END) / COUNT(*) AS sidewalk_damage_rate
FROM `bigquery-public-data.new_york.tree_census_2015`
WHERE boroname IS NOT NULL
GROUP BY borough
ORDER BY sidewalk_damage_rate DESC;