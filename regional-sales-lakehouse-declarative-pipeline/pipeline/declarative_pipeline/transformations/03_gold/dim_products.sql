CREATE OR REFRESH STREAMING TABLE dim_products;

APPLY CHANGES INTO dim_products
FROM STREAM(products_clean_view)
KEYS (product_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;