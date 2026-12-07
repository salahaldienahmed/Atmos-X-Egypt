<div align="center">
  <!-- لوجو Atmos-X الأساسي بحجم كبير وبارز -->
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="05_Assets/Logos/Atmos-X_Dark.png">
    <source media="(prefers-color-scheme: light)" srcset="05_Assets/Logos/Atmos-X_Dark.png">
    <img alt="Atmos-X Logo" src="05_Assets/Logos/Atmos-X_Dark.png" width="380">
  </picture>

  <!-- كلمة Powered by بحجم صغير ومسافة رأسية ضيقة -->
  <p style="margin: 12px 0 6px 0;"><font size="2" color="gray"><i>Powered by</i></font></p>

  <!-- لوجو DATA NOVA بحجم متوسط وواضح كختم فرعي -->
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="05_Assets/Logos/Logo-Dark.png">
    <source media="(prefers-color-scheme: light)" srcset="05_Assets/Logos/Logo-Light.png">
    <img alt="DATA NOVA Logo" src="05_Assets/Logos/Logo-Dark.png" width="140">
  </picture>
</div>

<br>

# Atmos-X: Egyptian Governorates Air Quality & Weather Analytics

## Project Name
**Atmos-X** *(Powered by DATA NOVA Team — DEPI Data Analysis Track)*

## Project Idea
An end-to-end data analytics project aimed at monitoring, evaluating, and comparing air quality, weather conditions, and year-over-year climate shifts across **9 Egyptian governorates** (**2024–2025**) covering **Industrial**, **Coastal**, **Agricultural**, and **Desert** regions. The project transforms raw **Open-Meteo API** data into actionable environmental insights through interactive, dark-themed Glassmorphism dashboards in **Excel** and **Power BI**.

## 🔄 End-to-End Architecture & Pipeline

```mermaid
flowchart LR
    A([Python API\nExtraction]) --> B[(Python Cleaning &\nSQL ETL Pipeline)]
    B --> C{{Power Query\nM-Code}}
    C --> D[(Star Schema\nModeling & DAX)]
    D --> E([Excel Executive\nDashboard])
    D --> F([Power BI Interactive\nDashboard])
```

## 🛠️ Tools & Technologies Used
<div align="left">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL" />
  <img src="