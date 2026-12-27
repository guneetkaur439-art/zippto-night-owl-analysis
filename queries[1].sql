-- Zippto Night Owl Analysis: Q1-Q12 SQL Reference Queries
-- Note: Final numeric verification was executed in Python/Colab after MySQL Workbench
-- blocked LOCAL INFILE (Error 2068). Canonicalize city aliases before aggregating.

-- Q1: Cleaned delivered orders
SELECT COUNT(*) AS cleaned_delivered_orders
FROM orders
WHERE UPPER(TRIM(status)) = 'DELIVERED'
  AND COALESCE(LOWER(TRIM(is_test)), 'false') NOT IN ('1', 'true', 'yes');

-- Q2: Net GMV by canonical city
WITH canon_orders AS (
  SELECT *,
    CASE LOWER(TRIM(city))
      WHEN 'bengaluru' THEN 'Bengaluru'
      WHEN 'bangalore' THEN 'Bengaluru'
      WHEN 'blr' THEN 'Bengaluru'
      WHEN 'mumbai' THEN 'Mumbai'
      WHEN 'bombay' THEN 'Mumbai'
      WHEN 'gurugram' THEN 'Gurugram'
      WHEN 'gurgaon' THEN 'Gurugram'
      WHEN 'hyderabad' THEN 'Hyderabad'
      WHEN 'hyd' THEN 'Hyderabad'
      ELSE INITCAP(TRIM(city))
    END AS city_canon
  FROM orders
  WHERE UPPER(TRIM(status)) = 'DELIVERED'
)
SELECT city_canon, SUM(gmv - COALESCE(refund_amount, 0)) AS net_gmv
FROM canon_orders
GROUP BY city_canon
ORDER BY net_gmv DESC;

-- Q3: Night order share since launch (cutoff: 2026-09-28 00:00:00 IST)
SELECT
  100.0 * AVG(CASE WHEN HOUR(ts_ist) BETWEEN 0 AND 3 THEN 1.0 ELSE 0.0 END) AS night_share_pct
FROM orders_clean
WHERE ts_ist >= TIMESTAMP '2026-09-28 00:00:00';

-- Q4: Night AOV (GMV)
SELECT AVG(gmv) AS night_aov
FROM orders_clean
WHERE HOUR(ts_ist) BETWEEN 0 AND 3;

-- Q5: Night on-time %
SELECT
  100.0 * AVG(CASE WHEN delivered_minutes <= promised_minutes THEN 1.0 ELSE 0.0 END) AS on_time_pct
FROM orders_clean
WHERE HOUR(ts_ist) BETWEEN 0 AND 3;

-- Q6-Q12: Placeholder / cohort / experiment queries (verify exact column names in schema)
-- Q6: Contribution margin per night order (ex fixed store-night cost)
-- Q7: City-level night contribution margin & fixed night store cost (INR 2,300 / store-night)
-- Q8: Night repeat customer rate
-- Q9-Q12: Fill from your Colab experiment_assignment.csv & questions.md output
