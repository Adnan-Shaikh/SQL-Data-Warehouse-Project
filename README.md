# 🏢 Data Warehouse Project (MySQL)

A end-to-end data warehouse built with **MySQL**, following the medallion architecture (Bronze → Silver → Gold). The project consolidates sales data from multiple source systems into a clean, analytics-ready model that supports reporting and business decision-making.

This project is based on the data warehouse tutorial by [Data With Baraa](https://www.youtube.com/@DataWithBaraa), which I re-implemented using MySQL.

---
## 📓 Project Documentation
Detailed notes, project planning, and documentation are available on Notion:
👉 [View the full project on Notion](https://app.notion.com/p/Data-Warehouse-project-421e0ab5578a80989030c901d26ff7b6?source=copy_link)

## 📌 Project Overview

- **Goal:** Build a modern data warehouse that integrates data from CRM and ERP sources, cleans it, and models it for analytics.
- **Database:** MySQL
- **Approach:** ETL pipeline with a layered (medallion) architecture
- **Output:** A star schema with fact and dimension tables ready for BI tools and SQL analysis
  
---

## 🏗️ Data Architecture

The warehouse follows the **Medallion Architecture** with three layers:

- **Bronze Layer:** Raw data loaded as-is from the source CSV files (CRM and ERP). No transformations.
- **Silver Layer:** Cleaned and standardized data. Includes data cleansing, normalization, handling of duplicates and nulls, and fixing data types.
- **Gold Layer:** Business-ready data modeled into a star schema for reporting and analytics.
<img width="1048" height="658" alt="Screenshot 2026-12-11 235805" src="https://github.com/user-attachments/assets/b3a6d02e-9dbd-42f4-a00e-10d73a5b9d73" />
---

## 🔄 Data Lineage

The data lineage diagram shows how data flows from the source systems through each layer, and which tables feed into the final gold views. It makes it easy to trace any column in the gold layer back to its original source table.
<img width="1117" height="615" alt="Screenshot 2026-12-11 235823" src="https://github.com/user-attachments/assets/3d38c7d6-7711-40ca-8093-65d3b54ebe89" />
---

## 🔗 Integration Model

The integration model shows how the different source tables (CRM and ERP) are connected to each other. It identifies the keys used to join customer, product, and sales data across systems, which is the foundation for building the gold layer.
<img width="1135" height="692" alt="Screenshot 2026-12-11 235838" src="https://github.com/user-attachments/assets/525a1a89-60cb-49bb-a013-8d6bbf8f198d" />
---

## ⭐ Data Model (Star Schema)

The gold layer is designed as a **star schema** for fast and simple analytical queries:

- **Fact table:** Sales transactions (orders, quantities, amounts, dates)
- **Dimension tables:** Customers and Products, providing descriptive context for the facts

<img width="1105" height="512" alt="Screenshot 2026-12-11 235853" src="https://github.com/user-attachments/assets/8059ce69-e49a-4f3b-933f-5a9fa622e7b2" />
---

## 🛠️ Tech Stack

- **MySQL**: Database and ETL (stored procedures, views)
- **SQL**: Data cleaning, transformation, and modeling
- **CSV files**: Source data (CRM & ERP)
- **Draw.io / diagramming tool**: Architecture and model diagrams
- **Notion**: For Project Management
---

## 📂 Repository Structure

```
├── datasets/        # Source CSV files (CRM & ERP)
├── scripts/
│   ├── bronze/      # Raw data loading scripts
│   ├── silver/      # Cleaning & transformation scripts
│   └── gold/        # Star schema views
└── README.md
```

---

## 👋 About Me

Hi, I'm **Adnan Shaikh**, an aspiring data analyst and data engineer interested in SQL, data warehousing, and analytics. I'm currently learning and building projects to strengthen my skills in working with data.

- 💼 LinkedIn: https://www.linkedin.com/in/adnan-shaikh-5941b3317/
- 📧 Email: adnan12042006@gmail.com

---

## 🙏 Acknowledgements

Thanks to **Baraa Khatib Salkini (Data With Baraa)** for the excellent free tutorial that inspired this project.
