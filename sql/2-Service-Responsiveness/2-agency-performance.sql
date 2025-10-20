WITH closed_complaints AS (
  SELECT
    agency_name,
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    COUNT(unique_key) AS total_closed_complaints,
    AVG(DATE_DIFF(closed_date, created_date, DAY)) AS avg_resolution_days
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE closed_date IS NOT NULL
    AND borough IS NOT NULL
    AND borough NOT LIKE 'Unspecified'
    AND closed_date > created_date  
  GROUP BY agency_name, year, month_number
),

all_complaints AS (
  SELECT
    agency_name,
    EXTRACT(YEAR FROM created_date) AS year,
    EXTRACT(MONTH FROM created_date) AS month_number,
    COUNT(unique_key) AS total_service_requests
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE borough IS NOT NULL
    AND borough NOT LIKE 'Unspecified'
  GROUP BY agency_name, year, month_number
)

SELECT
  a.agency_name,
  a.year,
  a.month_number,
  a.total_service_requests,
  c.total_closed_complaints,
  c.avg_resolution_days
FROM all_complaints a
LEFT JOIN closed_complaints c
  ON a.agency_name = c.agency_name
  AND a.year = c.year
  AND a.month_number = c.month_number
ORDER BY a.agency_name, a.year, a.month_number;
