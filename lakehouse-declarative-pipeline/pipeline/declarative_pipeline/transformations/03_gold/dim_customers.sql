CREATE OR REFRESH STREAMING TABLE dim_customers;

APPLY CHANGES INTO dim_customers
FROM STREAM(customers_clean_view)
KEYS (customer_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;