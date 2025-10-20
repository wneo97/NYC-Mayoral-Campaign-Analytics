WITH monthly_cte AS (
  SELECT 
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    borough,
    COUNT(unique_key) AS monthly_complaints
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE borough IS NOT NULL 
    AND borough NOT LIKE ('Unspecified')
  GROUP BY year, month_number, borough
)
SELECT 
  year,
  month_number,
  borough,
  monthly_complaints,
  LAG(monthly_complaints) OVER (
    PARTITION BY borough, month_number   -- compare same month across years for each borough
    ORDER BY year
  ) AS prev_year_complaints
FROM monthly_cte
ORDER BY borough, year, month_number;
