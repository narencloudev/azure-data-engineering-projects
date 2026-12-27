CREATE OR REFRESH STREAMING TABLE bronze_products (
  CONSTRAINT valid_product_id EXPECT (product_id IS NOT NULL),
  CONSTRAINT valid_price EXPECT (price > 0)
) AS
SELECT * FROM STREAM(platform_dev.declarative.source_products);