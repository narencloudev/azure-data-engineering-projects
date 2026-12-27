CREATE OR REFRESH STREAMING LIVE VIEW sales_clean_view AS
SELECT
  CAST(sales_id AS INT) AS sales_id,
  CAST(customer_id AS INT) AS customer_id,
  CAST(product_id AS INT) AS product_id,
  CAST(quantity AS INT) AS quantity,
  CAST(amount AS DECIMAL(10,2)) AS amount,
  CAST(sale_timestamp AS TIMESTAMP) AS sale_timestamp
FROM STREAM(bronze_sales)
WHERE sales_id IS NOT NULL
  AND quantity > 0
  AND amount > 0;

CREATE OR REFRESH STREAMING TABLE silver_sales (
  sales_id INT,
  customer_id INT,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  sale_timestamp TIMESTAMP
);

APPLY CHANGES INTO silver_sales
FROM STREAM(sales_clean_view)
KEYS (sales_id)
SEQUENCE BY sale_timestamp
STORED AS SCD TYPE 1;