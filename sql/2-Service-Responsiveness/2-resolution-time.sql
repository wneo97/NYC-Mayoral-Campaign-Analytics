SELECT
  agency_name,
  EXTRACT(YEAR FROM created_date) AS year,
  EXTRACT(MONTH FROM created_date) AS month_number,
  AVG(DATE_DIFF(closed_date, created_date, DAY)) AS avg_resolution_days,
  COUNT(unique_key) AS total_closed_complaints
FROM `bigquery-public-data.new_york.311_service_requests`
WHERE closed_date IS NOT NULL
  AND borough IS NOT NULL
  AND borough NOT LIKE 'Unspecified'
  AND closed_date > created_date
GROUP BY agency_name, year, month_number
ORDER BY agency_name, year, month_number;
