<div align="center">

# 🌩️ Az&#117;re Data Engineering Projects

### End-to-End data pipelines on Microsoft Az&#117;re and Databricks

Metadata-driven ingestion · Medallion architecture · Data quality · CDC · Governed lakehouse design

</div>

---

## 🚀 Projects

### **→** 🏥 [1. Healthcare Data Engineering Platform](./healthcare-data-engineering-platform)

> Metadata-driven data platform for a multi-hospital healthcare network. One reusable ADF pipeline ingests every source from a SQL control table, with automatic auditing and email reporting on every run.

| | |
| --- | --- |
| 🔄 **Ingestion** | Az&#117;re Data Factory, metadata-driven, Postgres and CSV sources |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |
| ⚡ **Processing** | Databricks, PySpark |
| 🔁 **Load Types** | Full reload, append, watermark-based merge |
| 📧 **Auditing** | Audit log tables and Logic Apps email alerts |
| 🔐 **Governance** | Unity Catalog, Az&#117;re Key Vault, managed identities |

![ADF](https://img.shields.io/badge/Azure_Data_Factory-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![PySpark](https://img.shields.io/badge/PySpark-E25A1C?style=flat-square&logo=apachespark&logoColor=white)
![Unity Catalog](https://img.shields.io/badge/Unity_Catalog-FF3621?style=flat-square&logo=databricks&logoColor=white)
![Logic Apps](https://img.shields.io/badge/Logic_Apps-0F6CBD?style=flat-square&logo=microsoftazure&logoColor=white)

---

### **→** 🛒 [2. Regional Sales Lakehouse using Lakeflow Declarative Pipelines](./regional-sales-lakehouse-declarative-pipeline)

> Declarative pipeline combining East and West regional sales into one trusted dimensional model, handling new data, changed data, and bad data automatically.

| | |
| --- | --- |
| 🧵 **Pipeline** | Lakeflow Declarative Pipelines, SQL |
| 🔀 **Multi-Source** | Append Flow combining East and West sales |
| ✅ **Data Quality** | Expectations with quarantine for invalid records |
| 🔁 **Change Handling** | AUTO CDC with SCD Type 1 and Type 2 |
| 📊 **Gold Layer** | dim_customers, dim_products, fact_sales |
| 🏠 **Architecture** | Bronze, Silver, Gold medallion on Delta Lake |

![Lakeflow](https://img.shields.io/badge/Lakeflow-Declarative_Pipelines-FF3621?style=flat-square&logo=databricks&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=flat-square&logo=postgresql&logoColor=white)
![AUTO CDC](https://img.shields.io/badge/AUTO_CDC-Upserts-DC2626?style=flat-square)
![SCD](https://img.shields.io/badge/SCD_Type_1_&_2-History-7C3AED?style=flat-square)
