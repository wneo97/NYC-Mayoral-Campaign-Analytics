WITH population_cte AS (
  SELECT 'BRONX' AS borough, 1384724 AS population UNION ALL
  SELECT 'BROOKLYN', 2617631 UNION ALL
  SELECT 'MANHATTAN', 1660664 UNION ALL
  SELECT 'QUEENS', 2316841 UNION ALL
  SELECT 'STATEN ISLAND', 498212
),

-- Step 1: Aggregate monthly complaints
monthly_cte AS (
  SELECT 
    EXTRACT(YEAR FROM created_date) AS year,
    CONCAT('Q', CAST(CEIL(EXTRACT(MONTH FROM created_date)/3) AS STRING)) AS quarter,
    borough,
    COUNT(unique_key) AS monthly_complaints
  FROM `bigquery-public-data.new_york.311_service_requests`
  WHERE borough IS NOT NULL 
    AND borough NOT LIKE 'Unspecified'
  GROUP BY year, quarter, borough
),

-- Step 2: Aggregate monthly into quarterly complaints
quarterly_cte AS (
  SELECT
    year,
    quarter,
    borough,
    SUM(monthly_complaints) AS quarterly_complaints
  FROM monthly_cte
  GROUP BY year, quarter, borough
)

-- Step 3: Final select with normalization and past 3 quarters
SELECT
  q.year,
  q.quarter,
  q.borough,
  q.quarterly_complaints,
  ROUND(q.quarterly_complaints / p.population * 1000, 2) AS complaints_per_1000,

  -- Previous 1, 2, 3 quarters
  LAG(q.quarterly_complaints, 1) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) AS prev_quarter_1,
  LAG(q.quarterly_complaints, 2) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) AS prev_quarter_2,
  LAG(q.quarterly_complaints, 3) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) AS prev_quarter_3,

  -- Previous quarters normalized per 1,000 residents
  ROUND(LAG(q.quarterly_complaints, 1) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) / p.population * 1000, 2) AS prev_quarter_1_per_1000,
  ROUND(LAG(q.quarterly_complaints, 2) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) / p.population * 1000, 2) AS prev_quarter_2_per_1000,
  ROUND(LAG(q.quarterly_complaints, 3) OVER (PARTITION BY q.borough ORDER BY q.year, q.quarter) / p.population * 1000, 2) AS prev_quarter_3_per_1000

FROM quarterly_cte q
JOIN population_cte p
  ON q.borough = p.borough
ORDER BY q.borough, q.year, q.quarter;
