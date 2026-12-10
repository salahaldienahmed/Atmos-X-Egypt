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
    A([Python API\nExtraction]) --> B[(Python Cleaning, EDA &\nSQL ETL Pipeline)]
    B --> C{{Power Query\nM-Code}}
    C --> D[(Star Schema\nModeling & DAX/TMDL)]
    D --> E([Excel Executive\nDashboard])
    D --> F([Power BI Interactive\nDashboard])
```

## 🛠️ Tools & Technologies Used
<div align="left">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL" />
  <img src="https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white" alt="Excel" />
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI" />
</div>

## 📊 KPIs & Key Findings (2024–2025)

| KPI / Metric | 2-Year Average | Key Insight |
| :--- | :---: | :--- |
| **Average US AQI (0–500)** | **74.92** | Rose **+5.9%** YoY (`72.76` in 2024 → `77.07` in 2025); **Matrouh** is cleanest (`49.74`) |
| **Average Temperature & Humidity** | **23.68 °C \| 52.40%** | Summer avg `30.7°C`, Winter avg `16.2°C`; slight temp dip (`-0.97%` YoY) |
| **Particulate Matter (PM2.5 & PM10)** | **19.59 \| 52.81 µg/m³** | **Aswan** recorded extreme dust/particulate spikes (Avg AQI: `134.81`, PM10: `202.91`) |
| **Gaseous Pollutants (SO₂, NO₂, O₃, CO)** | **SO₂: 17.25 \| O₃: 78.13 µg/m³** | **Cairo & Giza** lead in combustion gases (`SO₂: 46.03`, `NO₂: 31.39`); **Red Sea** leads in Ozone (`104.5` in 2025) |
| **Wind Speed, Gusts & Pressure** | **12.30 \| 25.16 km/h \| 1011.1 hPa** | **Red Sea** recorded peak wind gusts (`35.02 km/h`); overall wind speed dropped `-13.26%` YoY |

## 📈 Excel Executive Dashboard Previews

<details open>
<summary><strong>Click to expand/collapse Excel Dashboard Pages (4 Views)</strong></summary>
<br>

| 1. Executive Overview | 2. Air Quality Trends |
| :---: | :---: |
| ![Excel Overview](05_Assets/Excel_Previews/1_Overview.jpg) | ![Excel Air Quality](05_Assets/Excel_Previews/2_Air_Quality.jpg) |

| 3. Weather & Climate | 4. Governorates Comparison |
| :---: | :---: |
| ![Excel Weather](05_Assets/Excel_Previews/3_Weather_Climate.jpg) | ![Excel Governorates](05_Assets/Excel_Previews/4_Governorates.jpg) |

</details>

## 🖥️ Power BI Dashboard Previews

<details open>
<summary><strong>Click to expand/collapse Power BI Report Pages (8 Views)</strong></summary>
<br>

| 1. Intro & Live Overview | 2. Weather Analytics |
| :---: | :---: |
| ![Intro](05_Assets/PowerBI_Previews/1_Intro.jpeg) | ![Weather](05_Assets/PowerBI_Previews/2_Weather.jpeg) |

| 3. Air Quality & Particulates | 4. Air Pollutants (Gases & Dust) |
| :---: | :---: |
| ![Air Quality](05_Assets/PowerBI_Previews/3_Air_Quality.jpeg) | ![Air Pollutants](05_Assets/PowerBI_Previews/4_Air_Pollutants.jpeg) |

| 5. Wind Condition Analysis | 6. Climate Change (2024 vs. 2025) |
| :---: | :---: |
| ![Wind Condition](05_Assets/PowerBI_Previews/5_Wind_Condition.jpeg) | ![Climate Change](05_Assets/PowerBI_Previews/6_Climate_Change.jpeg) |

| 7. Executive Summary & Recommendations | 8. WHO Annual Guideline Tooltip |
| :---: | :---: |
| ![Info](05_Assets/PowerBI_Previews/7_Info.jpeg) | <img src="05_Assets/PowerBI_Previews/8_Tooltip.jpeg" width="380"> |

</details>

## 🧩 Pipeline, Python EDA, Modeling & TMDL Visuals

<details open>
<summary><strong>Click to expand/collapse Pipeline, Python EDA, Star Schema & TMDL Visuals</strong></summary>
<br>

| Python EDA: Governorate Comparison | Python EDA: Monthly PM2.5 Heatmap |
| :---: | :---: |
| ![Governorate Comparison](05_Assets/Pipeline/governorate_comparison.jpeg) | ![Monthly PM2.5 Heatmap](05_Assets/Pipeline/monthly_pm25_heatmap.jpeg) |

| Power Query: Grouped Rows | Core Star Schema |
| :---: | :---: |
| ![Power Query Group By](05_Assets/Pipeline/PowerQuery_GroupBy.jpg) | ![Star Schema](05_Assets/Pipeline/Model_StarSchema.jpeg) |

| UI & Live Data Tables | Measures & Folders Hierarchy |
| :---: | :---: |
| ![UI & Live Data](05_Assets/Pipeline/Model_UI_Live.jpeg) | ![Measures Hierarchy](05_Assets/Pipeline/measures.jpeg) |

| TMDL Definitions & Measures | |
| :---: | :---: |
| <img src="05_Assets/Pipeline/TMDL.jpeg" width="520"> | |

</details>

## 📋 Work Plan
1. **Requirement Gathering & Domain Research:** Defining project scope, target audience, and key environmental problems across 9 Egyptian governorates.
2. **Data Collection:** Automated hourly and daily data extraction from Open-Meteo API using Python.
3. **Data Pre-processing & Integration:** Cleaning, uniting (`UNION ALL`), and joining datasets using Python, SQL, and Power Query (M-code).
4. **Data Modeling:** Designing a clean **Star Schema** (`Fact_Weather` connected to `Dim_Date`, `Dim_Governorate`, `Dim_WeatherCode`, and `Dim_AQI_Category`) plus dedicated UI & Live Data tables.
5. **Calculations & DAX:** Formulating DAX measures and TMDL structures for YoY comparisons, WHO thresholds, and environmental KPIs.
6. **UI/UX Design & Dashboarding:** Designing customized Glassmorphism / Dark UI templates and building final interactive dashboards in Excel and Power BI.

## 👥 Team Members & Roles
- **Abdelrhman Mohamed Sharaf (Data Engineer):** Data Pre-processing, Data Integration using SQL (Joins & Unions), and Data Visualization using Python.
- **Ahmed Ekramy Elnaggar (Business / Research Analyst):** Domain Research, Identifying Environmental Problems & Solutions, Business Requirements Gathering, and Documentation.
- **Mohamed Osama Roshdy (BI Developer):** Data Collection via Python, DAX/TMDL Development, Data Visualization, and Power BI Dashboard Engineering.
- **Mostafa Mohamed Gaber (Quality Assurance / Research Analyst):** Domain Research, Data Validation, KPI Identification, and Assisting in Problem-Solving Strategies.
- **Salah Al-Dien Ahmed Salah (Team Leader & Data Analyst):** Project Management, Workflow Verification, Data Pre-processing via Power Query (Excel & Power BI), Data Modeling, Excel Executive Dashboard Design, UI/UX Development, GitHub Repository Management, and Interactive Web Portfolio.

## 🎓 Instructor
**Eng. Kareem Bakli**

## 📂 Project Files & Repository Structure
- `01_Data/01_Raw/`: Raw extracted CSV files (`AirQuality`, `Weather`, `Daily`).
- `01_Data/02_Cleaned/AtmosX_Egypt_Clean_Dataset.zip`: Final unified and cleaned analytical dataset.
- `02_Scripts/Python/01_Data_Extraction_and_Export.py`: Automated API extraction script for weather, air quality, and daily data.
- `02_Scripts/Python/02_Data_Cleaning.py`: Python cleaning and preprocessing pipeline.
- `02_Scripts/Python/03_Data_Visualization.ipynb`: Python exploratory data analysis (EDA) & visualization notebook (governorate comparison & monthly PM2.5 heatmap).
- `02_Scripts/SQL/03_ETL_SQL_Pipeline.sql`: SQL Server ETL script (unions, joins, and date standardization).
- `03_Dashboards/Excel/04_AtmosX_Excel_Project.xlsm`: Macro-enabled Excel Executive Dashboard (4 interactive views).
- `03_Dashboards/PowerBI/05_AtmosX_PowerBI_Dashboard.pbix`: Final interactive Power BI analytical dashboard (8 views + WHO tooltip).
- `04_Presentation/`: Final project defense presentation slide deck.
- `05_Assets/`: Logos (`Logos/`), Excel dashboard previews (`Excel_Previews/`), pipeline/EDA/model/TMDL visuals (`Pipeline/`), and Power BI report previews (`PowerBI_Previews/`).
