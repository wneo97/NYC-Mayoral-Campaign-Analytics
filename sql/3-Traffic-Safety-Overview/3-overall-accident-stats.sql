WITH monthly_cte AS (
  SELECT
    EXTRACT(YEAR FROM timestamp) AS year,
    EXTRACT(MONTH FROM timestamp) AS month_number,
    borough,
    COUNT(unique_key) AS total_accidents,
    SUM(number_of_persons_injured) AS total_injured,
    SUM(number_of_persons_killed) AS total_killed
  FROM `bigquery-public-data.new_york.nypd_mv_collisions`
  WHERE timestamp IS NOT NULL
    AND borough IN ('BROOKLYN', 'QUEENS', 'MANHATTAN', 'BRONX', 'STATEN ISLAND')
  GROUP BY year, month_number, borough
)

SELECT
  *,
  LAG(total_accidents) OVER (
    PARTITION BY borough, month_number
    ORDER BY year
  ) AS prev_year_accidents,
  LAG(total_injured) OVER (
    PARTITION BY borough, month_number
    ORDER BY year
  ) AS prev_year_injured,
  LAG(total_killed) OVER (
    PARTITION BY borough, month_number
    ORDER BY year
  ) AS prev_year_killed
FROM monthly_cte

