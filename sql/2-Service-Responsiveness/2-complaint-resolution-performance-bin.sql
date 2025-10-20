SELECT
  complaint_type,
  EXTRACT(YEAR FROM created_date) AS year,
  EXTRACT(MONTH FROM created_date) AS month_number,
  COUNT(unique_key) AS total_complaints,
  CASE
    WHEN DATE_DIFF(closed_date, created_date, DAY) < 7 THEN '< 7 days'
    WHEN DATE_DIFF(closed_date, created_date, DAY) BETWEEN 7 AND 30 THEN '7 - 30 days'
    WHEN DATE_DIFF(closed_date, created_date, DAY) BETWEEN 31 AND 90 THEN '31 - 90 days'
    ELSE '> 90 days'
  END AS resolution_bin
FROM `bigquery-public-data.new_york.311_service_requests`
WHERE closed_date IS NOT NULL
  AND complaint_type IS NOT NULL
GROUP BY complaint_type, year, month_number, resolution_bin
ORDER BY complaint_type, year, month_number, resolution_bin;
