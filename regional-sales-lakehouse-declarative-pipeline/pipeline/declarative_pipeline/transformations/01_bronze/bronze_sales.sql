CREATE STREAMING TABLE bronze_sales (
  sales_id INT,
  customer_id INT,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  sale_timestamp TIMESTAMP,
  source_region STRING,
  CONSTRAINT valid_sales_id EXPECT (sales_id IS NOT NULL),
  CONSTRAINT valid_quantity EXPECT (quantity > 0)
);

CREATE FLOW sales_east_flow AS
INSERT INTO bronze_sales BY NAME
SELECT *, 'East' AS source_region
FROM STREAM(platform_dev.declarative.source_sales_east);

CREATE FLOW sales_west_flow AS
INSERT INTO bronze_sales BY NAME
SELECT *, 'West' AS source_region
FROM STREAM(platform_dev.declarative.source_sales_west);