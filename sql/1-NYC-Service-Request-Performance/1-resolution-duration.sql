WITH monthly_cte AS (
  SELECT 
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    AVG(DATE_DIFF(closed_date, created_date, DAY)) AS avg_days_to_close
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE closed_date IS NOT NULL AND closed_date > created_date
  GROUP BY year, month_number
)
SELECT 
  year,
  month_number,
  avg_days_to_close,
  LAG(avg_days_to_close) OVER (
    PARTITION BY month_number 
    ORDER BY year
  ) AS prev_year_avg_days
FROM monthly_cte
ORDER BY year, month_number;
