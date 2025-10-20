SELECT
  complaint_type,
  EXTRACT(YEAR FROM created_date) AS year,
  EXTRACT(MONTH FROM created_date) AS month_number,
  COUNT(unique_key) AS total_complaints,
  AVG(DATE_DIFF(closed_date, created_date, DAY)) AS avg_resolution_days
FROM `bigquery-public-data.new_york.311_service_requests`
WHERE complaint_type IS NOT NULL
  AND closed_date IS NOT NULL       -- only include resolved complaints
  AND closed_date > created_date
GROUP BY complaint_type, year, month_number
ORDER BY total_complaints DESC;
