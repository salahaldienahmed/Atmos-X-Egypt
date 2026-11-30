"""
================================================================================
Atmos-X Project | 01 - Data Extraction & Export (All 9 Egyptian Governorates)
================================================================================
Extracts 2024-2025 Air Quality, Hourly Weather (14 variables), and Daily
Sunrise/Sunset data from Open-Meteo APIs for all 9 governorates:
  - Batch 1 (5 Govs): Cairo, Giza, Alexandria, Sharqia, Beheira
  - Batch 2 (4 Govs): Dakahlia, Aswan, Red Sea, Matrouh

Exports SQL-ready CSV files and Excel workbooks fully aligned with
03_ETL_SQL_Pipeline.sql.
================================================================================
"""

# Required packages:
# pip install openmeteo-requests requests-cache retry-requests requests numpy pandas openpyxl

import os
import openmeteo_requests
import pandas as pd
import requests
import requests_cache
from retry_requests import retry

# API Clients Setup
aq_session = retry(requests_cache.CachedSession(".cache_aq", expire_after=3600), retries=5, backoff_factor=0.2)
openmeteo_aq = openmeteo_requests.Client(session=aq_session)

weather_session = retry(requests_cache.CachedSession(".cache_weather", expire_after=-1), retries=5, backoff_factor=0.2)
openmeteo_weather = openmeteo_requests.Client(session=weather_session)

START_DATE = "2024-01-01"
END_DATE = "2025-12-31"

AIR_QUALITY_URL = "https://air-quality-api.open-meteo.com/v1/air-quality"
WEATHER_ARCHIVE_URL = "https://archive-api.open-meteo.com/v1/archive"

BATCH_1_LOCATIONS = {
    "Cairo": (30.0444, 31.2357),
    "Giza": (30.0131, 31.2089),
    "Alexandria": (31.2001, 29.9187),
    "Sharqia": (30.5877, 31.5020),
    "Beheira": (31.0364, 30.4698),
}

BATCH_2_LOCATIONS = {
    "Dakahlia": (31.0366, 31.3807),
    "Aswan": (24.0889, 32.8998),
    "Red Sea": (27.2579, 33.8116),
    "Matrouh": (31.3523, 27.2453),
}

AQ_VARIABLES = [
    "pm10", "pm2_5", "carbon_monoxide", "nitrogen_dioxide",
    "ozone", "us_aqi", "dust", "sulphur_dioxide",
]

WEATHER_HOURLY_VARIABLES = [
    "temperature_2m", "relative_humidity_2m", "apparent_temperature",
    "precipitation", "weather_code", "pressure_msl", "surface_pressure",
    "cloud_cover", "vapour_pressure_deficit", "wind_speed_10m",
    "wind_speed_100m", "wind_direction_10m", "wind_direction_100m",
    "wind_gusts_10m",
]

OUTPUT_DIR = "atmos_x_outputs"
os.makedirs(OUTPUT_DIR, exist_ok=True)


def extract_air_quality(locations: dict, time_col: str = "date") -> pd.DataFrame:
    params = {
        "latitude": [c[0] for c in locations.values()],
        "longitude": [c[1] for c in locations.values()],
        "hourly": AQ_VARIABLES,
        "start_date": START_DATE,
        "end_date": END_DATE,
    }
    responses = openmeteo_aq.weather_api(AIR_QUALITY_URL, params=params)
    frames = []
    for gov, response in zip(locations.keys(), responses):
        hourly = response.Hourly()
        data = {
            time_col: pd.date_range(
                start=pd.to_datetime(hourly.Time(), unit="s", utc=True),
                periods=hourly.Variables(0).ValuesLength(),
                freq=pd.Timedelta(seconds=hourly.Interval()),
            ).tz_localize(None)
        }
        for idx, var in enumerate(AQ_VARIABLES):
            data[var] = hourly.Variables(idx).ValuesAsNumpy()
        df = pd.DataFrame(data)
        df["Governorate"] = gov
        frames.append(df)
    return pd.concat(frames, ignore_index=True)


def extract_hourly_weather(locations: dict, time_col: str = "date") -> pd.DataFrame:
    params = {
        "latitude": [c[0] for c in locations.values()],
        "longitude": [c[1] for c in locations.values()],
        "start_date": START_DATE,
        "end_date": END_DATE,
        "hourly": WEATHER_HOURLY_VARIABLES,
    }
    responses = openmeteo_weather.weather_api(WEATHER_ARCHIVE_URL, params=params)
    frames = []
    for gov, response in zip(locations.keys(), responses):
        hourly = response.Hourly()
        data = {
            time_col: pd.date_range(
                start=pd.to_datetime(hourly.Time(), unit="s", utc=True),
                periods=hourly.Variables(0).ValuesAsNumpy().size,
                freq=pd.Timedelta(seconds=hourly.Interval()),
            ).tz_localize(None)
        }
        for idx, var in enumerate(WEATHER_HOURLY_VARIABLES):
            data[var] = hourly.Variables(idx).ValuesAsNumpy()
        df = pd.DataFrame(data)
        df["Governorate"] = gov
        frames.append(df)
    return pd.concat(frames, ignore_index=True)


def extract_daily_sun(locations: dict) -> pd.DataFrame:
    frames = []
    for gov, (lat, lon) in locations.items():
        params = {
            "latitude": lat,
            "longitude": lon,
            "start_date": START_DATE,
            "end_date": END_DATE,
            "daily": ["sunrise", "sunset"],
            "timezone": "Africa/Cairo",
        }
        res = requests.get(WEATHER_ARCHIVE_URL, params=params)
        res.raise_for_status()
        d = res.json()["daily"]
        frames.append(pd.DataFrame({
            "date_val": d["time"],
            "sunrise": d["sunrise"],
            "sunset": d["sunset"],
            "Governorate": gov,
        }))
    return pd.concat(frames, ignore_index=True)


# Execute Extraction
aq_file1_df = extract_air_quality(BATCH_1_LOCATIONS, time_col="date")
weather_file1_df = extract_hourly_weather(BATCH_1_LOCATIONS, time_col="date")
daily_file1_df = extract_daily_sun(BATCH_1_LOCATIONS)

aq_file2_df = extract_air_quality(BATCH_2_LOCATIONS, time_col="time")
weather_file2_df = extract_hourly_weather(BATCH_2_LOCATIONS, time_col="time")
daily_file2_df = extract_daily_sun(BATCH_2_LOCATIONS)

# Export SQL-Ready CSVs
aq_file1_df.to_csv(os.path.join(OUTPUT_DIR, "AirQuality_1.csv"), index=False)
aq_file2_df.to_csv(os.path.join(OUTPUT_DIR, "AirQuality_2.csv"), index=False)
weather_file1_df.to_csv(os.path.join(OUTPUT_DIR, "Weather_1.csv"), index=False)
weather_file2_df.to_csv(os.path.join(OUTPUT_DIR, "Weather_2.csv"), index=False)
daily_file1_df.to_csv(os.path.join(OUTPUT_DIR, "Daily_1.csv"), index=False)
daily_file2_df.to_csv(os.path.join(OUTPUT_DIR, "Daily_2.csv"), index=False)

# Export Excel Workbooks
with pd.ExcelWriter(os.path.join(OUTPUT_DIR, "Egypt_Air_Quality_9_Govs.xlsx"), engine="openpyxl") as w:
    aq_file1_df.to_excel(w, sheet_name="Batch1_5Govs", index=False)
    aq_file2_df.to_excel(w, sheet_name="Batch2_4Govs", index=False)

with pd.ExcelWriter(os.path.join(OUTPUT_DIR, "Egypt_Weather_9_Govs.xlsx"), engine="openpyxl") as w:
    weather_file1_df.to_excel(w, sheet_name="Batch1_5Govs", index=False)
    weather_file2_df.to_excel(w, sheet_name="Batch2_4Govs", index=False)

with pd.ExcelWriter(os.path.join(OUTPUT_DIR, "Egypt_Daily_Sun_9_Govs.xlsx"), engine="openpyxl") as w:
    daily_file1_df.to_excel(w, sheet_name="Batch1_5Govs", index=False)
    daily_file2_df.to_excel(w, sheet_name="Batch2_4Govs", index=False)
