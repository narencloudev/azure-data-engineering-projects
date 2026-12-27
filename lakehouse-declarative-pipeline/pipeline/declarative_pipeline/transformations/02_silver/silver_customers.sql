CREATE OR REFRESH STREAMING LIVE VIEW customers_clean_view AS
SELECT
  CAST(customer_id AS INT) AS customer_id,
  CAST(customer_name AS VARCHAR(100)) AS customer_name,
  CAST(region AS VARCHAR(50)) AS region,
  CAST(last_updated AS TIMESTAMP) AS last_updated
FROM STREAM(bronze_customers)
WHERE customer_id IS NOT NULL;

CREATE OR REFRESH STREAMING TABLE silver_customers;

APPLY CHANGES INTO silver_customers
FROM STREAM(customers_clean_view)
KEYS (customer_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 1;