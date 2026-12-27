CREATE OR REFRESH STREAMING TABLE bronze_customers (
  CONSTRAINT valid_customer_id EXPECT (customer_id IS NOT NULL),
  CONSTRAINT valid_region EXPECT (region IS NOT NULL)
) AS
SELECT * FROM STREAM(platform_dev.declarative.source_customers);