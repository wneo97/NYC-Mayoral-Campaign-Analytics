WITH monthly_stats AS (
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month_number,
    PARSE_DATE('%Y-%m', FORMAT_TIMESTAMP('%Y-%m', timestamp)) AS year_month,
    borough,

    COUNT(unique_key) AS total_accidents,

    -- Overall injury/fatality counts
    SUM(number_of_persons_injured) AS total_injured,
    SUM(number_of_persons_killed) AS total_killed,

    -- Cyclists
    SUM(number_of_cyclist_injured) AS cyclist_injured,
    SUM(number_of_cyclist_killed) AS cyclist_killed,

    -- Pedestrians
    SUM(number_of_pedestrians_injured) AS pedestrian_injured,
    SUM(number_of_pedestrians_killed) AS pedestrian_killed,

    -- Motorists
    SUM(number_of_motorist_injured) AS motorist_injured,
    SUM(number_of_motorist_killed) AS motorist_killed

  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  WHERE timestamp IS NOT NULL 
    AND borough IN ('BROOKLYN', 'QUEENS', 'MANHATTAN', 'BRONX', 'STATEN ISLAND')
  GROUP BY year, month_number, year_month, borough
)

SELECT
  *,
  
  -- Previous year's values for pedestrians
  LAG(pedestrian_injured, 1) OVER (
      PARTITION BY borough, month_number
      ORDER BY year
  ) AS prev_year_pedestrian_injured,
  
  LAG(pedestrian_killed, 1) OVER (
      PARTITION BY borough, month_number
      ORDER BY year
  ) AS prev_year_pedestrian_killed,
  
  -- Previous year's values for cyclists
  LAG(cyclist_injured, 1) OVER (
      PARTITION BY borough, month_number
      ORDER BY year
  ) AS prev_year_cyclist_injured,
  
  LAG(cyclist_killed, 1) OVER (
      PARTITION BY borough, month_number
      ORDER BY year
  ) AS prev_year_cyclist_killed

FROM monthly_stats

