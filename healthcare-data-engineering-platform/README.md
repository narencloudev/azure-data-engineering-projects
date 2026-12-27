# 🏥 Healthcare Data Engineering Platform

> *I built this project around a simple problem. A multi-hospital healthcare network receives data from an internal hospital system in SQL Server and recurring CSV feeds from external partners. Building a separate pipeline for every source is slow and hard to maintain. So I built one reusable ADF pipeline driven by a SQL control table: onboarding a new source means adding a row, not building a new pipeline.*

<table width="100%">
  <tr>
    <th align="left" width="25%">Field</th>
    <th align="left">Details</th>
  </tr>
  <tr>
    <td><b>Project Type</b></td>
    <td>End-to-End Data Engineering Project</td>
  </tr>
  <tr>
    <td><b>Platform</b></td>
    <td>【entity-Microsoft Azure¦canonical_name=Microsoft Azure】 and Databricks</td>
  </tr>
  <tr>
    <td><b>Language</b></td>
    <td>PySpark, SQL</td>
  </tr>
  <tr>
    <td><b>Architecture</b></td>
    <td>Metadata-Driven Medallion Architecture</td>
  </tr>
  <tr>
    <td><b>Layers</b></td>
    <td>Source, Bronze, Silver, Gold</td>
  </tr>
  <tr>
    <td><b>Final Output</b></td>
    <td>Gold reporting tables and dashboards</td>
  </tr>
  <tr>
    <td><b>Tags</b></td>
    <td><code>【entity-Microsoft Azure¦canonical_name=Microsoft Azure】</code> <code>Databricks</code> <code>Azure Data Factory</code> <code>PySpark</code> <code>【entity-Delta¦canonical_name=Delta】 Lake</code> <code>Unity Catalog</code> <code>ADLS Gen2</code> <code>SQL Server</code> <code>Metadata-Driven</code> <code>Logic Apps</code></td>
  </tr>
</table>

## 🎯 Problem

A multi-hospital healthcare network receives data from an internal hospital system in SQL Server and recurring CSV feeds from external partners. Building a separate pipeline for every source is slow to develop and hard to maintain.

I solved this with a **metadata-driven design**: one reusable ADF pipeline reads a SQL control table and ingests every source based on its configuration. Onboarding a new source means adding a row to the control table, not building a new pipeline.

---

## 🛠 How I Solved It

| Problem | Solution I Used |
|---|---|
| Every source needs a separate pipeline | One reusable ADF pipeline driven by a SQL control table |
| New source onboarding takes development time | Add a row in table_config, no new pipeline needed |
| Sources load in different ways | Full reload, append, and watermark-based merge in the same generic notebooks |
| No visibility when a run fails | Audit log tables with row counts and status for every stage |
| Team does not know run status | Logic Apps status email with HTML results table after every run |
| Credentials stored in pipelines | Unity Catalog, Key Vault, and managed identities, no passwords in pipeline definitions |
| Raw data not ready for reporting | Bronze, Silver, Gold medallion layers on 【entity-Delta¦canonical_name=Delta】 Lake |

---

## 🏗 Architecture

Data flows from the source systems through ingestion and transformation to consumption, with orchestration, governance, and CI/CD wrapped around the pipeline.

| Layer | What I Used |
|---|---|
| 🔄 **Ingestion** | Azure Data Factory, driven by metadata from a SQL control table |
| ⚡ **Transformation** | Databricks with PySpark and 【entity-Delta¦canonical_name=Delta】 Lake, through Bronze, Silver, and Gold layers |
| 🗂 **Orchestration** | ADF pipelines with a SQL database holding control, watermark, and audit tables |
| 🔐 **Governance & Security** | Unity Catalog, Azure Key Vault, and managed identities |
| 📧 **Alerting** | Azure Logic Apps for automatic status emails |
| 🚀 **CI/CD** | 【entity-GitHub¦canonical_name=GitHub】, for both ADF and Databricks repositories |
| 📊 **Consumption** | Databricks AI/BI Dashboards built on Gold tables |

---

## 🔁 How It Works

1. I maintain source configurations in the **table_config** control table
2. The ADF pipeline reads the control table and picks up every active source
3. Data is ingested from **SQL Server and CSV** sources into the Landing zone
4. Databricks notebooks load data into **Bronze** as raw 【entity-Delta¦canonical_name=Delta】 tables
5. **Silver** applies cleaning, standardization, and data quality checks
6. **Gold** builds curated reporting tables for dashboards
7. Every stage writes to the **audit_log** table with row counts and status
8. Logic Apps sends a status email with an HTML results table after every run

---

## ✨ Key Features

- **Metadata-driven ingestion:** One ADF pipeline ingests every source, relational or file-based, based on rows in a SQL control table
- **Full and incremental loads:** Full reload, append, and watermark-based merge strategies, handled by the same generic notebooks
- **Medallion architecture:** Bronze, Silver, and Gold layers on 【entity-Delta¦canonical_name=Delta】 Lake, with a supporting calendar dimension table
- **Automated auditing and alerting:** Every stage of every run is logged, and a status email goes out automatically via Logic Apps, whether the run succeeds or fails
- **Credential-less access:** Unity Catalog storage credentials and managed identities throughout, with no account keys or passwords in pipeline definitions
- **CI/CD for both platforms:** Feature-branch and pull-request workflows for ADF and Databricks Repos

---

## 📁 Repository Structure

| Folder | Contents |
|---|---|
| `01_Sources Data/` | Sample source data and setup scripts: SQL Server source table DDL and seed data, plus initial and incremental CSV drops for external partner feeds |
| `02_Metadata Table Queries/` | DDL and seed scripts for the ctrl schema: table_config, watermark, and audit_log |
| `03_Gold STTM/` | Source-to-target mapping workbook used to design the Gold-layer notebooks |
| `04_Azure Data Factory Repository/` | ADF Git-integrated repo: pipelines, datasets, linked services, and factory config |
| `05_Databricks_Repository/` | Databricks notebooks: Landing-to-Bronze, Bronze-to-Silver, calendar dimension builder, and Gold-layer reporting notebooks |

---

## ⚠️ Problems I Faced

- **One pipeline for every source:** building separate pipelines was slow and hard to maintain. I solved it with a metadata-driven design using a SQL control table.
- **Different load types:** some sources needed full reload, some append, some incremental merge. I handled all three in the same generic notebooks using load type configuration.
- **Tracking incremental data:** without watermarks, every run would reload full data. I stored watermark values and updated them after every successful run.
- **Silent failures:** pipeline failures were not visible to the team. I added audit logging and Logic Apps email alerts for both success and failure.
- **Credential management:** storing keys in pipeline definitions is unsafe. I used managed identities and Unity Catalog storage credentials instead.

---

## ✅ What I Achieved

- Built one reusable ADF pipeline that ingests SQL Server and CSV sources from a control table
- Reduced new source onboarding to adding a configuration row
- Implemented full reload, append, and watermark-based merge loads
- Built Bronze, Silver, and Gold layers on 【entity-Delta¦canonical_name=Delta】 Lake
- Added audit logging and automatic email reporting for every run
- Secured access using Unity Catalog, Key Vault, and managed identities
- Set up CI/CD for both ADF and Databricks repositories

> [!IMPORTANT]
> *Final result: any new healthcare source can be onboarded by adding one row, and every run is audited and reported automatically.*

---

## 🛠 Tech Stack

Azure Data Factory · ADLS Gen2 · Azure SQL Database · Azure Key Vault · Azure Logic Apps · Databricks · Delta Lake · Unity Catalog · PySpark · SQL Server · 【entity-GitHub¦canonical_name=GitHub】
