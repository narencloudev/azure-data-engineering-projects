CREATE OR REFRESH STREAMING TABLE quarantine_sales AS
SELECT *,
  CASE
    WHEN sales_id IS NULL THEN 'Missing sales_id'
    WHEN quantity <= 0 THEN 'Invalid quantity'
    WHEN amount <= 0 THEN 'Invalid amount'
  END AS quarantine_reason,
  current_timestamp() AS quarantined_at
FROM STREAM(bronze_sales)
WHERE sales_id IS NULL OR quantity <= 0 OR amount <= 0;