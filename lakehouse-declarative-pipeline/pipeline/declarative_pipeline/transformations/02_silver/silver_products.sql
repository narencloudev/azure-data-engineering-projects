CREATE OR REFRESH STREAMING LIVE VIEW products_clean_view AS
SELECT
  CAST(product_id AS INT) AS product_id,
  CAST(product_name AS VARCHAR(100)) AS product_name,
  CAST(category AS VARCHAR(50)) AS category,
  CAST(price AS DECIMAL(10,2)) AS price,
  CAST(last_updated AS TIMESTAMP) AS last_updated
FROM STREAM(bronze_products)
WHERE product_id IS NOT NULL
  AND price > 0;

CREATE OR REFRESH STREAMING TABLE silver_products;

APPLY CHANGES INTO silver_products
FROM STREAM(products_clean_view)
KEYS (product_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;