WITH monthly_cte AS (
  SELECT 
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    COUNT(unique_key) AS monthly_complaints
  FROM `bigquery-public-data.new_york.311_service_requests`
  GROUP BY year, month_number
)
SELECT 
  year,
  month_number,
  monthly_complaints,
  LAG(monthly_complaints) OVER (
    PARTITION BY month_number         -- same month across years
    ORDER BY year
  ) AS prev_year_complaints
FROM monthly_cte
ORDER BY year, month_number;