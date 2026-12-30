<div align="left">

# 🌩 Azure Data Engineering Projects

### End-to-end Azure and Databricks data pipelines with metadata-driven ingestion, medallion architecture, data quality, CDC, and governed lakehouse design.

</div>


---

## 🚀 Projects

### **Project 1 →** 🏥 [Healthcare Data Engineering Platform](./healthcare-data-engineering-platform)

> Metadata-driven data platform for a multi-hospital healthcare network. One reusable ADF pipeline ingests every source from a SQL control table, with automatic auditing and email reporting on every run.

<table>
  <tr><td width="300">🔄 <b>Ingestion</b></td><td width="700">Azure Data Factory, metadata-driven, SQL Server and CSV sources</td></tr>
  <tr><td width="300">🏠 <b>Architecture</b></td><td width="700">Bronze, Silver, Gold medallion on Delta Lake</td></tr>
  <tr><td width="300">⚡ <b>Processing</b></td><td width="700">Databricks, PySpark</td></tr>
  <tr><td width="300">🔁 <b>Load Types</b></td><td width="700">Full reload, append, watermark-based merge</td></tr>
  <tr><td width="300">📧 <b>Auditing</b></td><td width="700">Audit log tables and Logic Apps email alerts</td></tr>
  <tr><td width="300">🔐 <b>Governance</b></td><td width="700">Unity Catalog, Azure Key Vault, managed identities</td></tr>
</table>

`ADF` `PySpark` `Unity Catalog` `Logic Apps` `SQL Server` `Metadata-Driven`

---

### **Project 2 →** 🛒 [Regional Sales Lakehouse using Lakeflow Declarative Pipelines](./regional-sales-lakehouse-declarative-pipeline)

> Declarative pipeline combining East and West regional sales into one trusted dimensional model, handling new data, changed data, and bad data automatically.

<table>
  <tr><td width="300">🧵 <b>Pipeline</b></td><td width="700">Lakeflow Declarative Pipelines, SQL</td></tr>
  <tr><td width="300">🔀 <b>Multi-Source</b></td><td width="700">Append Flow combining East and West sales</td></tr>
  <tr><td width="300">✅ <b>Data Quality</b></td><td width="700">Expectations with invalid records dropped and tracked through metrics</td></tr>
  <tr><td width="300">🔁 <b>Change Handling</b></td><td width="700">AUTO CDC with SCD Type 1 and Type 2</td></tr>
  <tr><td width="300">📊 <b>Gold Layer</b></td><td width="700">dim_customers, dim_products, fact_sales</td></tr>
  <tr><td width="300">🏠 <b>Architecture</b></td><td width="700">Bronze, Silver, Gold medallion on Delta Lake</td></tr>
</table>

`Lakeflow` `SQL` `Append Flow` `Expectations` `AUTO CDC` `SCD Type 1 & 2`
