<div align="left">

# 🌩 Azure Data Engineering Projects

### End-to-end Azure and Databricks data pipelines with metadata-driven ingestion, medallion architecture, data quality, CDC, and governed lakehouse design.

</div>

---

## 🚀 Projects

### **Project 1 →** 🏥 [Healthcare Data Engineering Platform](./healthcare-data-engineering-platform)

> Metadata-driven data platform for a multi-hospital healthcare network. One reusable ADF pipeline ingests every source from a SQL control table, with automatic auditing and email reporting on every run.

| | |
| --- | --- |
| 🔄 **Ingestion** | Azure Data Factory, metadata-driven, SQL Server and CSV sources |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |
| ⚡ **Processing** | Databricks, PySpark |
| 🔁 **Load Types** | Full reload, append, watermark-based merge |
| 📧 **Auditing** | Audit log tables and Logic Apps email alerts |
| 🔐 **Governance** | Unity Catalog, Azure Key Vault, managed identities |

`ADF` `PySpark` `Unity Catalog` `Logic Apps` `SQL Server` `Metadata-Driven`

---

### **Project 2 →** 🛒 [Regional Sales Lakehouse using Lakeflow Declarative Pipelines](./regional-sales-lakehouse-declarative-pipeline)

> Declarative pipeline combining East and West regional sales into one trusted dimensional model, handling new data, changed data, and bad data automatically.

| | |
| --- | --- |
| 🧵 **Pipeline** | Lakeflow Declarative Pipelines, SQL |
| 🔀 **Multi-Source** | Append Flow combining East and West sales |
| ✅ **Data Quality** | Expectations with invalid records dropped and tracked through metrics |
| 🔁 **Change Handling** | AUTO CDC with SCD Type 1 and Type 2 |
| 📊 **Gold Layer** | dim_customers, dim_products, fact_sales |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |

`Lakeflow` `SQL` `Append Flow` `Expectations` `AUTO CDC` `SCD Type 1 & 2`
