CREATE OR REFRESH STREAMING TABLE fact_sales;

APPLY CHANGES INTO fact_sales
FROM STREAM(sales_clean_view)
KEYS (sales_id)
SEQUENCE BY sale_timestamp
STORED AS SCD TYPE 1;