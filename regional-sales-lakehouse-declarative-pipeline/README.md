# Databricks Declarative Pipelines: From Regional Sales Data to a Trusted Business Report

![Databricks](https://img.shields.io/badge/Databricks-Lakeflow-FF3621?style=for-the-badge)
![SQL](https://img.shields.io/badge/Language-SQL-2563EB?style=for-the-badge)
![Architecture](https://img.shields.io/badge/Architecture-Medallion-7C3AED?style=for-the-badge)

![Streaming Tables](https://img.shields.io/badge/Streaming_Tables-Incremental-0EA5E9?style=flat-square)
![Append Flow](https://img.shields.io/badge/Append_Flow-Multi_Source-F97316?style=flat-square)
![Expectations](https://img.shields.io/badge/Expectations-Data_Quality-16A34A?style=flat-square)
![Auto CDC](https://img.shields.io/badge/Auto_CDC-Upserts-DC2626?style=flat-square)
![SCD Type 1](https://img.shields.io/badge/SCD_Type_1-Latest_Value-64748B?style=flat-square)
![SCD Type 2](https://img.shields.io/badge/SCD_Type_2-History-D97706?style=flat-square)
![Dimensional Modelling](https://img.shields.io/badge/Dimensional_Modelling-Dim_and_Fact-7C3AED?style=flat-square)


| Field | Details |
| --- | --- |
| **Project Type** | End-to-End Data Engineering Project |
| **Platform** | Databricks Lakeflow Declarative Pipelines |
| **Language** | SQL |
| **Architecture** | Medallion Architecture |
| **Layers** | Source, Bronze, Silver, Gold |
| **Final Output** | Business-ready dimensional model |

> *I built this project around a simple business problem. A sales company receives customer, product, and sales data every day. Sales arrive separately from the East and West regions. Customers move between regions, product categories change, and some records arrive with invalid values. The business does not want raw tables. The business wants one trusted answer: how much did we sell, by region and category?*

---

## Index

| # | Section |
| :---: | --- |
| 1 | [Business Requirement](#business-requirement) |
| 2 | [How I Solved It](#how-i-solved-it) |
| 3 | [Repository Structure](#repository-structure) |
| 4 | [Architecture](#architecture) |
| 5 | [Source Layer](#source-layer) |
| 6 | [Bronze Layer](#bronze-layer-raw-data-with-quality-checks) |
| 7 | [Silver Layer](#silver-layer-clean-and-trusted-data) |
| 8 | [Gold Layer](#gold-layer-dimensional-model) |
| 9 | [Job and Schedule](#job-and-schedule) |
| 10 | [Validation](#validation) |
| 11 | [Debugging](#debugging) |
| 12 | [CI/CD](#cicd) |
| 13 | [Problems I Faced](#problems-i-faced) |
| 14 | [What I Achieved](#what-i-achieved) |
| 15 | [Interview Recall](#interview-recall) |
| 16 | [References & Further Reading](#references--further-reading) |

---

## Business Requirement

- Customer data tells who bought and which region they belong to
- Product data tells what was sold and which category it belongs to
- Sales data arrives separately from East and West regions
- Customers can move regions, and product category or price can change
- Some records arrive with missing IDs, invalid quantity, or invalid amount

**Requirement:** one trusted, business-ready model for sales analysis by region and category, handling new data, changed data, and bad data automatically.

---

## How I Solved It

| Problem | Solution I Used |
| --- | --- |
| East and West sales arrive separately | Append Flow into one `bronze_sales` table |
| Invalid records enter the pipeline | Expectations in Bronze |
| Inconsistent types and values | Clean streaming views in Silver |
| Records change over time | Auto CDC with keys and sequence columns |
| History must be preserved | SCD Type 2 dimensions |
| Only latest value is needed | SCD Type 1 tables |
| Business needs analysis-ready data | Gold dimensions and fact |
| Complex dependencies | Declarative Pipelines builds the DAG |

> [!IMPORTANT]
>
> *I only declared what each table should contain. Databricks handled the execution order, dependencies, incremental processing, and pipeline orchestration.*

---

## Repository Structure

```text
declarative/
├── README.md
├── databricks.yml
│
├── resources/
│   └── sales_pipeline.pipeline.yml
│
└── pipeline/
    └── declarative_pipeline/
        ├── explorations/
        │   ├── source_setup
        │   ├── test.sql
        │   └── tutorial_reference.sql
        │
        ├── tests/
        │   └── test_example.py
        │
        └── transformations/
            ├── 01_bronze/
            │   ├── bronze_customers.sql
            │   ├── bronze_products.sql
            │   └── bronze_sales.sql
            │
            ├── 02_silver/
            │   ├── silver_customers.sql
            │   ├── silver_products.sql
            │   └── silver_sales.sql
            │
            ├── 03_gold/
            │   ├── dim_customers.sql
            │   ├── dim_products.sql
            │   └── fact_sales.sql
            │
            └── quarantine_sales.sql
```

> [!NOTE]
>
> *Pipeline code lives inside `transformations`. Files inside `explorations` are only for source setup and checking data, and do not run as part of the pipeline. Bundle configuration lives at the repository root, outside the pipeline folder.*

---

## Architecture

```text
┌──────────────────┐     ┌───────────────────┐     ┌───────────────────┐
│  SOURCE          │     │  BRONZE (Raw)     │     │  SILVER (Clean)   │
│                  │────▶│                   │────▶│                   │
│ • Customers      │     │ • Streaming Tables│     │ • Clean Views     │
│ • Products       │     │ • Expectations    │     │ • Casting         │
│ • East Sales     │     │ • Append Flow     │     │ • Filtering       │
│ • West Sales     │     │ • source_region   │     │ • Auto CDC        │
└──────────────────┘     └───────────────────┘     └─────────┬─────────┘
                                                             │
                                                             ▼
                                                   ┌───────────────────┐
                                                   │  GOLD (Business)  │
                                                   │                   │
                                                   │ • dim_customers   │
                                                   │ • dim_products    │
                                                   │ • fact_sales      │
                                                   │ • SCD Type 1 & 2  │
                                                   └───────────────────┘
```

| Layer | Table Type | API Used | Purpose |
| --- | --- | --- | --- |
| Bronze | Streaming Table | `CREATE OR REFRESH STREAMING TABLE` | Raw ingestion with expectations |
| Bronze Sales | Streaming Table | `CREATE FLOW` Append Flow | Combine East and West sales into one table |
| Silver | Streaming Live View | `CREATE OR REFRESH STREAMING LIVE VIEW` | Casting, filtering, and cleaning |
| Silver | Streaming Table | `APPLY CHANGES INTO` Auto CDC | Trusted current and historical records |
| Gold Dimensions | Streaming Table | Auto CDC with SCD Type 2 | Region, category, and price history |
| Gold Fact | Streaming Table | Auto CDC with SCD Type 1 | Latest version of every sale |
| Quarantine | Streaming Table | Expectations with drop action | Isolate invalid sales records |

---

## Source Layer

I created source tables in a separate schema, keeping raw input data separate from pipeline output data.

- `source_customers`: customer and region details
- `source_products`: product, category, and price details
- `source_sales_east`: East region sales
- `source_sales_west`: West region sales

> [!TIP]
>
> *Sales were intentionally split into East and West to simulate a real business scenario where data arrives region by region.*

####   `pipeline/declarative_pipeline/explorations/source_setup`

```sql
CREATE TABLE IF NOT EXISTS platform_dev.declarative.source_customers (
  customer_id INT,
  customer_name STRING,
  region STRING,
  last_updated TIMESTAMP
);

CREATE TABLE IF NOT EXISTS platform_dev.declarative.source_products (
  product_id INT,
  product_name STRING,
  category STRING,
  price DECIMAL(10,2),
  last_updated TIMESTAMP
);

CREATE TABLE IF NOT EXISTS platform_dev.declarative.source_sales_east (
  sales_id INT,
  customer_id INT,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  sale_timestamp TIMESTAMP
);

CREATE TABLE IF NOT EXISTS platform_dev.declarative.source_sales_west (
  sales_id INT,
  customer_id INT,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  sale_timestamp TIMESTAMP
);
```

### In This Layer, I Did

Created the raw data foundation, ready for ingestion into Bronze.

---

## Bronze Layer: Raw Data with Quality Checks

Bronze answers: **what did we receive?**

- One streaming table per source entity
- No business logic in Bronze
- Expectations identify invalid records at ingestion
- Append Flow combines East and West sales into `bronze_sales`
- `source_region` preserves the origin of every sale
- Invalid sales records are isolated in quarantine

| Expectation Action | Meaning |
| --- | --- |
| Warn | Keep the record and record the violation |
| Drop | Drop or quarantine the invalid record |
| Fail | Fail the update so bad data cannot pass silently |

####   `transformations/01_bronze/bronze_customers.sql`

```sql
CREATE OR REFRESH STREAMING TABLE bronze_customers (
  CONSTRAINT valid_customer_id EXPECT (customer_id IS NOT NULL),
  CONSTRAINT valid_region EXPECT (region IS NOT NULL)
) AS
SELECT * FROM STREAM(platform_dev.declarative.source_customers);
```

####   `transformations/01_bronze/bronze_products.sql`

```sql
CREATE OR REFRESH STREAMING TABLE bronze_products (
  CONSTRAINT valid_product_id EXPECT (product_id IS NOT NULL),
  CONSTRAINT valid_price EXPECT (price > 0)
) AS
SELECT * FROM STREAM(platform_dev.declarative.source_products);
```

####   `transformations/01_bronze/bronze_sales.sql`

```sql
CREATE OR REFRESH STREAMING TABLE bronze_sales (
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
```

### In This Layer, I Did

Ingested raw data incrementally and protected the pipeline with data quality expectations.

---

## Silver Layer: Clean and Trusted Data

Silver answers: **what is true?**

- Clean streaming views cast columns to correct data types
- Invalid records are filtered before Auto CDC
- Auto CDC applies updates using keys and sequence columns
- `silver_customers` uses SCD Type 1 for current customer state
- `silver_products` uses SCD Type 2 for product history
- `silver_sales` uses SCD Type 1 for the latest sale version

> [!IMPORTANT]
>
> *The sequence column decides which record is latest. Without a correct sequence column, Auto CDC cannot reliably handle out-of-order updates.*

####   `transformations/02_silver/silver_customers.sql`

```sql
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
```

####   `transformations/02_silver/silver_products.sql`

```sql
CREATE OR REFRESH STREAMING LIVE VIEW products_clean_view AS
SELECT
  CAST(product_id AS INT) AS product_id,
  CAST(product_name AS VARCHAR(100)) AS product_name,
  CAST(category AS VARCHAR(50)) AS category,
  CAST(price AS DECIMAL(10,2)) AS price,
  CAST(last_updated AS TIMESTAMP) AS last_updated
FROM STREAM(bronze_products)
WHERE product_id IS NOT NULL AND price > 0;

CREATE OR REFRESH STREAMING TABLE silver_products;

APPLY CHANGES INTO silver_products
FROM STREAM(products_clean_view)
KEYS (product_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;
```

####   `transformations/02_silver/silver_sales.sql`

```sql
CREATE OR REFRESH STREAMING LIVE VIEW sales_clean_view AS
SELECT
  CAST(sales_id AS INT) AS sales_id,
  CAST(customer_id AS INT) AS customer_id,
  CAST(product_id AS INT) AS product_id,
  CAST(quantity AS INT) AS quantity,
  CAST(amount AS DECIMAL(10,2)) AS amount,
  CAST(source_region AS VARCHAR(20)) AS source_region,
  CAST(sale_timestamp AS TIMESTAMP) AS sale_timestamp
FROM STREAM(bronze_sales)
WHERE sales_id IS NOT NULL AND quantity > 0 AND amount > 0;

CREATE OR REFRESH STREAMING TABLE silver_sales;

APPLY CHANGES INTO silver_sales
FROM STREAM(sales_clean_view)
KEYS (sales_id)
SEQUENCE BY sale_timestamp
STORED AS SCD TYPE 1;
```

### In This Layer, I Did

Cleaned, standardized, and maintained trusted records using clean views and Auto CDC.

---

## Gold Layer: Dimensional Model

Gold answers: **what does the business want to analyze?**

- `dim_customers`: who bought, with region history
- `dim_products`: what was bought, with category and price history
- `fact_sales`: sale events with one latest version per sale

In SCD Type 2, `__START_AT` and `__END_AT` define record validity. The current row has a null `__END_AT`.

####   `transformations/03_gold/dim_customers.sql`

```sql
CREATE OR REFRESH STREAMING TABLE dim_customers;

APPLY CHANGES INTO dim_customers
FROM STREAM(customers_clean_view)
KEYS (customer_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;
```

####   `transformations/03_gold/dim_products.sql`

```sql
CREATE OR REFRESH STREAMING TABLE dim_products;

APPLY CHANGES INTO dim_products
FROM STREAM(products_clean_view)
KEYS (product_id)
SEQUENCE BY last_updated
STORED AS SCD TYPE 2;
```

####   `transformations/03_gold/fact_sales.sql`

```sql
CREATE OR REFRESH STREAMING TABLE fact_sales;

APPLY CHANGES INTO fact_sales
FROM STREAM(sales_clean_view)
KEYS (sales_id)
SEQUENCE BY sale_timestamp
STORED AS SCD TYPE 1;
```

####   Business Query: Sales by Region and Category

```sql
SELECT
  c.region,
  p.category,
  SUM(f.amount) AS total_sales,
  SUM(f.quantity) AS total_quantity
FROM fact_sales f
JOIN dim_customers c
  ON f.customer_id = c.customer_id
 AND c.__END_AT IS NULL
JOIN dim_products p
  ON f.product_id = p.product_id
 AND p.__END_AT IS NULL
GROUP BY c.region, p.category
ORDER BY total_sales DESC;
```

### In This Layer, I Did

Built a business-ready dimensional model for sales analysis by region and category.

---

## Job and Schedule

In a real project, the pipeline does not run manually every day. I scheduled it through a Lakeflow Job created in the Databricks UI.

- Created a Job with the Declarative Pipeline as a pipeline task
- Used triggered mode, so the pipeline processes new data and stops
- Scheduled the Job daily after source data arrival
- Enabled failure notifications for the Job
- Checked Job run history after every scheduled run

> [!NOTE]
>
> *Triggered mode is the right choice for daily data. Continuous mode is only needed when the business needs near real-time freshness.*

### In This Section, I Did

Automated the pipeline execution using a scheduled Lakeflow Job.

---

## Validation

- Validated the pipeline before running it, to catch SQL and dependency errors early
- Checked the pipeline DAG to confirm Bronze, Silver, and Gold dependencies
- Checked expectation metrics for passed and failed records
- Verified East and West records together in `bronze_sales`
- Verified SCD Type 2 history using `__START_AT` and `__END_AT`
- Verified Gold dimensions and fact after incremental data changes

> [!TIP]
>
> *Empty quarantine is good news. It means no record failed the expectations.*

####   `pipeline/declarative_pipeline/explorations/test.sql`

```sql
SELECT * FROM dim_customers ORDER BY customer_id, __START_AT;
SELECT * FROM dim_products ORDER BY product_id, __START_AT;
SELECT * FROM fact_sales ORDER BY sales_id;

SELECT source_region, COUNT(*) AS total_records
FROM bronze_sales
GROUP BY source_region;
```

---

## Debugging

- Checked the failed flow first, not the full pipeline
- Used event logs to find the exact error and failed dataset
- Checked table metrics to see where records dropped
- Used lineage to trace a Gold table back to its source
- Fixed one layer at a time: Source, Bronze, Silver, then Gold
- Avoided full refresh unless the table logic or schema truly changed

> [!WARNING]
>
> *Full refresh reprocesses all source data. I used it carefully, only when required.*

---

## CI/CD

- Kept pipeline code in Git with layer-wise folders
- Used separate catalog and schema values for development and production
- Validated code before merging changes
- Used Databricks Asset Bundles with `databricks.yml` at the repository root
- Kept pipeline configuration in `resources/sales_pipeline.pipeline.yml`
- Kept the Job and schedule in the Databricks UI

> [!IMPORTANT]
>
> *Environment values should be configuration, not hard-coded changes in every SQL file.*

####   `databricks.yml`

```yaml
bundle:
  name: databricks-declarative-pipelines-project

include:
    - resources/*.yml

variables:
  catalog:
    description: Target Unity Catalog catalog
    default: platform_dev

  schema:
    description: Target schema for pipeline tables
    default: declarative

targets:
  dev:
    mode: development
    default: true
    variables:
      catalog: platform_dev
      schema: declarative

  prod:
    mode: production
    variables:
      catalog: platform_prod
      schema: declarative
```

####   `resources/sales_pipeline.pipeline.yml`

```yaml
resources:
  pipelines:
    sales_pipeline:
      name: sales_declarative_pipeline_${bundle.target}
      catalog: ${var.catalog}
      schema: ${var.schema}
      serverless: true
      continuous: false
      channel: CURRENT

      libraries:
                - glob:
            include: ../pipeline/declarative_pipeline/transformations/**
```

```bash
databricks bundle validate --target dev
databricks bundle deploy --target dev
databricks bundle run sales_pipeline --target dev
```

---

## Problems I Faced

- **Two sales sources:** creating two Bronze sales tables would complicate every downstream layer. I solved it with Append Flow into one `bronze_sales` table.
- **Invalid records:** bad IDs and invalid values could reach Gold. I added expectations in Bronze and filters in Silver clean views.
- **Changing records:** simple append logic would duplicate customers and products. I used Auto CDC with keys and sequence columns.
- **History confusion:** SCD Type 1 and Type 2 look similar until data changes. I verified history using `__START_AT` and `__END_AT`.
- **Pipeline structure:** source code, explorations, and bundle configuration must stay separate, otherwise the pipeline tries to run files that are not pipeline transformations.
- **Free Edition limits:** running multiple pipelines exhausts resources quickly, so I maintained one active pipeline at a time.

---

## What I Achieved

- Built an end-to-end Medallion Architecture pipeline in SQL
- Combined regional sales sources using Append Flow
- Enforced data quality using expectations
- Cleaned streaming data using streaming live views
- Handled updates and history using Auto CDC, SCD Type 1, and SCD Type 2
- Built Gold dimensions and a fact table for business analysis
- Scheduled the pipeline through a Lakeflow Job
- Validated and debugged the pipeline using DAG, metrics, lineage, and event logs

> [!IMPORTANT]
>
> *Final result: raw regional data enters the pipeline, and a trusted dimensional model comes out, ready for business analysis.*

---

## Interview Recall

<details>
<summary><b>Why Declarative Pipelines?</b></summary>

I declare tables, transformations, and quality rules in SQL. Databricks manages dependencies, execution order, incremental processing, and monitoring.
</details>

<details>
<summary><b>Why Append Flow?</b></summary>

East and West sales append incrementally into one `bronze_sales` streaming table. A new region needs only one more flow.
</details>

<details>
<summary><b>Streaming table vs materialized view?</b></summary>

A streaming table processes only new data incrementally. A materialized view stores a computed result for business queries.
</details>

<details>
<summary><b>What does Auto CDC do?</b></summary>

It applies upserts using keys and a sequence column, and maintains SCD Type 1 or SCD Type 2 without manual merge code.
</details>

<details>
<summary><b>How do you debug a failed pipeline?</b></summary>

I check the failed flow, event logs, expectation metrics, and lineage, then fix the earliest failing layer first.
</details>

---

## References & Further Reading

| # | Reference | What It Covers |
| :---: | --- | --- |
| 1 | [Spark Declarative Pipelines Programming Guide](https://spark.apache.org/docs/latest/declarative-pipelines-programming-guide.html) | Open-source API docs |
| 2 | [Databricks Lakeflow Declarative Pipelines](https://docs.databricks.com/aws/en/ldp/) | Official Databricks documentation |
| 3 | [Bringing Declarative Pipelines to Apache Spark](https://www.databricks.com/blog/bringing-declarative-pipelines-apache-spark) | Databricks engineering blog |
| 4 | [Medallion Architecture Explained](https://www.databricks.com/glossary/medallion-architecture) | Bronze, Silver, Gold pattern guide |
| 5 | [CDC with `create_auto_cdc_flow`](https://docs.databricks.com/aws/en/ldp/cdc) | Change Data Capture API reference |
| 6 | [Unity Catalog with Pipelines](https://docs.databricks.com/aws/en/ldp/unity-catalog) | Governance and permissions |
| 7 | [Databricks CLI: Install & Overview](https://docs.databricks.com/aws/en/dev-tools/cli/) | Official CLI documentation |
| 8 | [Databricks CLI: Authentication](https://docs.databricks.com/aws/en/dev-tools/cli/authentication) | All supported auth methods |
| 9 | [Databricks Asset Bundles Overview](https://docs.databricks.com/aws/en/dev-tools/bundles/) | DAB reference docs |
| 10 | [Bundle Deployment Modes](https://docs.databricks.com/aws/en/dev-tools/bundles/deployment-modes) | Dev vs prod targets |
| 11 | [Pipelines CLI Reference](https://docs.databricks.com/aws/en/dev-tools/cli/pipelines-commands) | `databricks pipelines` commands |