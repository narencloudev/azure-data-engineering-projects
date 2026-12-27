CREATE OR REFRESH MATERIALIZED VIEW business_sales AS
SELECT
  c.region,
  p.category,
  SUM(f.quantity * f.amount) AS total_sales
FROM fact_sales f
JOIN dim_customers c
  ON f.customer_id = c.customer_id
  AND c.__END_AT IS NULL
JOIN dim_products p
  ON f.product_id = p.product_id
  AND p.__END_AT IS NULL
GROUP BY c.region, p.category;