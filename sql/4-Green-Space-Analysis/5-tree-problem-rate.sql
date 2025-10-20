SELECT
  boroname AS borough,
  COUNT(*) AS total_trees,
  SUM(CASE 
    WHEN root_stone = 'Yes' 
      OR root_grate = 'Yes' 
      OR root_other = 'Yes'
      OR trunk_wire = 'Yes' 
      OR trnk_light = 'Yes' 
      OR trnk_other = 'Yes'
      OR brch_light = 'Yes' 
      OR brch_shoe = 'Yes' 
      OR brch_other = 'Yes'
    THEN 1 
    ELSE 0 
  END) AS trees_with_problems,
  ROUND(SUM(CASE 
    WHEN root_stone = 'Yes' 
      OR root_grate = 'Yes' 
      OR root_other = 'Yes'
      OR trunk_wire = 'Yes' 
      OR trnk_light = 'Yes' 
      OR trnk_other = 'Yes'
      OR brch_light = 'Yes' 
      OR brch_shoe = 'Yes' 
      OR brch_other = 'Yes'
    THEN 1 
    ELSE 0 
  END) / COUNT(*), 4) AS problem_rate
FROM `bigquery-public-data.new_york.tree_census_2015`
WHERE boroname IS NOT NULL
GROUP BY borough
ORDER BY problem_rate DESC;