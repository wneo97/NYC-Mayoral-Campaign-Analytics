WITH monthly_response AS (
  SELECT
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    borough,
    COUNT(closed_date) AS closed_count,
    COUNT(unique_key) AS total_complaints,
    SAFE_DIVIDE(COUNT(closed_date), COUNT(unique_key)) AS response_rate
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE borough IS NOT NULL
    AND borough NOT LIKE 'Unspecified'
  GROUP BY year, month_number, borough
)

SELECT
  *,
  LAG(response_rate) OVER (
    PARTITION BY borough, month_number
    ORDER BY year
  ) AS prev_year_response_rate
FROM monthly_response
ORDER BY borough, year, month_number;
