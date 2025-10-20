WITH open_complaints_cte AS (
  SELECT
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    borough,
    COUNT(unique_key) AS open_complaints
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE borough IS NOT NULL
    AND borough NOT LIKE 'Unspecified'
    AND closed_date IS NULL 
    AND status NOT IN ('Closed', 'Email Sent', 'Closed - Testing', 'Unassigned', 'Unspecified')
  GROUP BY year, month_number, borough
)

SELECT
  *,
  LAG(open_complaints) OVER (
    PARTITION BY borough, month_number
    ORDER BY year
  ) AS prev_year_open_complaints
FROM open_complaints_cte
ORDER BY borough, year, month_number;
