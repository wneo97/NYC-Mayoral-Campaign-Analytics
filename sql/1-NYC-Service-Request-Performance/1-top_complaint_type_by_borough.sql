SELECT 
  EXTRACT(YEAR FROM created_date) AS year,
  EXTRACT(MONTH FROM created_date) AS month_number,
  borough,
  complaint_type,
  COUNT(unique_key) AS total_complaints
FROM `bigquery-public-data.new_york.311_service_requests`
WHERE borough IS NOT NULL 
  AND borough NOT LIKE 'Unspecified'
GROUP BY year, month_number, borough, complaint_type

