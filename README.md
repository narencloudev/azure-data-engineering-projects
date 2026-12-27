<div align="left">

# 🌩️ Az&#117;re Data Engineering Projects

### End-to-End data pipelines on Microsoft Az&#117;re and Databricks

</div>

---

## 🚀 Projects

### **Project 1 →** 🏥 [Healthcare Data Engineering Platform](./healthcare-data-engineering-platform)

> Metadata-driven data platform for a multi-hospital healthcare network. One reusable ADF pipeline ingests every source from a SQL control table, with automatic auditing and email reporting on every run.

| | |
| --- | --- |
| 🔄 **Ingestion** | Az&#117;re Data Factory, metadata-driven, Postgres and CSV sources |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |
| ⚡ **Processing** | Databricks, PySpark |
| 🔁 **Load Types** | Full reload, append, watermark-based merge |
| 📧 **Auditing** | Audit log tables and Logic Apps email alerts |
| 🔐 **Governance** | Unity Catalog, Az&#117;re Key Vault, managed identities |

`ADF` `PySpark` `Unity Catalog` `Logic Apps`

---

### **Project 2 →** 🛒 [Regional Sales Lakehouse using Lakeflow Declarative Pipelines](./regional-sales-lakehouse-declarative-pipeline)

> Declarative pipeline combining East and West regional sales into one trusted dimensional model, handling new data, changed data, and bad data automatically.

| | |
| --- | --- |
| 🧵 **Pipeline** | Lakeflow Declarative Pipelines, SQL |
| 🔀 **Multi-Source** | Append Flow combining East and West sales |
| ✅ **Data Quality** | Expectations with quarantine for invalid records |
| 🔁 **Change Handling** | AUTO CDC with SCD Type 1 and Type 2 |
| 📊 **Gold Layer** | dim_customers, dim_products, fact_sales |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |

`Lakeflow` `SQL` `AUTO CDC` `SCD`
