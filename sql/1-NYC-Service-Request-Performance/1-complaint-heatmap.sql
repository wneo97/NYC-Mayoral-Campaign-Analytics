SELECT
  EXTRACT(YEAR FROM created_date) AS year,
  EXTRACT(MONTH FROM created_date) AS month_number,
  borough,
  complaint_type,
  CONCAT(CAST(latitude AS STRING), ',', CAST(longitude AS STRING)) AS lat_long,
  COUNT(unique_key) AS num_complaints
FROM `bigquery-public-data.new_york.311_service_requests`
WHERE latitude IS NOT NULL 
  AND longitude IS NOT NULL
  AND borough IS NOT NULL
  AND borough NOT LIKE 'Unspecified'
GROUP BY year, month_number, borough, complaint_type, lat_long
