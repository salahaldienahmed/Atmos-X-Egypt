"""
================================================================================
Atmos-X Project | 02 - Data Cleaning & Standardization
================================================================================
Applies the project cleaning rules:
  1. Drops 'carbon_dioxide' if present (incomplete in 2024).
  2. Standardizes datetime columns (timezone-naive for Excel/SQL compatibility).
  3. Standardizes governorate names (e.g., 'Red_Sea' -> 'Red Sea') for clean JOINs.
================================================================================
"""

import os
import pandas as pd

DATA_DIR = "atmos_x_outputs"


def clean_csv(filename: str, time_col: str, gov_col: str = "Governorate") -> None:
    path = os.path.join(DATA_DIR, filename)
    if not os.path.exists(path):
        return

    df = pd.read_csv(path)

    # 1. Drop incomplete carbon_dioxide column if present
    if "carbon_dioxide" in df.columns:
        df.drop(columns=["carbon_dioxide"], inplace=True)

    # 2. Standardize datetime column (timezone-naive)
    if time_col in df.columns:
        df[time_col] = pd.to_datetime(df[time_col]).dt.tz_localize(None)

    # 3. Standardize governorate naming for SQL JOINs
    if gov_col in df.columns:
        df[gov_col] = df[gov_col].astype(str).str.strip().replace({"Red_Sea": "Red Sea"})

    df.to_csv(path, index=False)


if __name__ == "__main__":
    clean_csv("AirQuality_1.csv", time_col="date")
    clean_csv("AirQuality_2.csv", time_col="time")
    clean_csv("Weather_1.csv", time_col="date")
    clean_csv("Weather_2.csv", time_col="time")
    clean_csv("Daily_1.csv", time_col="date_val")
    clean_csv("Daily_2.csv", time_col="date_val")
