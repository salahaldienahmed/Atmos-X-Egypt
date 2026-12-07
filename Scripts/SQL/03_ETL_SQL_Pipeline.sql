/* ============================================================================
   Atmos-X Project | 03 - ETL SQL Pipeline (SQL Server)
   ============================================================================
   Loads cleaned CSV outputs from atmos_x_outputs, combines Batch 1 & Batch 2
   using UNION ALL, standardizes date/time data types, and builds the final
   unified table: dbo.Combined_Environmental_Data_Clean.
   ============================================================================ */

-- 1. Create and select database safely
IF DB_ID('AirQualityDB') IS NULL
BEGIN
    CREATE DATABASE AirQualityDB;
END;
GO

USE AirQualityDB;
GO

/* ============================================================================
   STEP 1: Create Staging Tables & BULK INSERT CSV Files
   NOTE: Update the folder path below if atmos_x_outputs is in another location
   ============================================================================ */

-- --- Air Quality Staging ---
DROP TABLE IF EXISTS dbo.AirQuality_File1;
CREATE TABLE dbo.AirQuality_File1 (
    [date]            VARCHAR(50),
    pm10              FLOAT,
    pm2_5             FLOAT,
    carbon_monoxide   FLOAT,
    nitrogen_dioxide  FLOAT,
    ozone             FLOAT,
    us_aqi            FLOAT,
    dust              FLOAT,
    sulphur_dioxide   FLOAT,
    Governorate       VARCHAR(100)
);

DROP TABLE IF EXISTS dbo.AirQuality_File2;
CREATE TABLE dbo.AirQuality_File2 (
    [time]            VARCHAR(50),
    pm10              FLOAT,
    pm2_5             FLOAT,
    carbon_monoxide   FLOAT,
    nitrogen_dioxide  FLOAT,
    ozone             FLOAT,
    us_aqi            FLOAT,
    dust              FLOAT,
    sulphur_dioxide   FLOAT,
    Governorate       VARCHAR(100)
);

BULK INSERT dbo.AirQuality_File1
FROM 'C:\AtmosX\atmos_x_outputs\AirQuality_1.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

BULK INSERT dbo.AirQuality_File2
FROM 'C:\AtmosX\atmos_x_outputs\AirQuality_2.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

-- --- Hourly Weather Staging ---
DROP TABLE IF EXISTS dbo.Weather_File1;
CREATE TABLE dbo.Weather_File1 (
    [date]                VARCHAR(50),
    temperature           FLOAT,
    relative_humidity     FLOAT,
    apparent_temperature  FLOAT,
    precipitation         FLOAT,
    weather_code          FLOAT,
    pressure_msl          FLOAT,
    surface_pressure      FLOAT,
    cloud_cover           FLOAT,
    vapour_pressure       FLOAT,
    wind_speed_10m        FLOAT,
    wind_speed            FLOAT,
    wind_direction_10m    FLOAT,
    wind_direction        FLOAT,
    wind_gusts            FLOAT,
    Governorate           VARCHAR(100)
);

DROP TABLE IF EXISTS dbo.Weather_File2;
CREATE TABLE dbo.Weather_File2 (
    [time]                VARCHAR(50),
    temperature           FLOAT,
    relative_humidity     FLOAT,
    apparent_temperature  FLOAT,
    precipitation         FLOAT,
    weather_code          FLOAT,
    pressure_msl          FLOAT,
    surface_pressure      FLOAT,
    cloud_cover           FLOAT,
    vapour_pressure       FLOAT,
    wind_speed_10m        FLOAT,
    wind_speed            FLOAT,
    wind_direction_10m    FLOAT,
    wind_direction        FLOAT,
    wind_gusts            FLOAT,
    Governorate           VARCHAR(100)
);

BULK INSERT dbo.Weather_File1
FROM 'C:\AtmosX\atmos_x_outputs\Weather_1.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

BULK INSERT dbo.Weather_File2
FROM 'C:\AtmosX\atmos_x_outputs\Weather_2.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

-- --- Daily Sunrise/Sunset Staging ---
DROP TABLE IF EXISTS dbo.Daily_File1;
CREATE TABLE dbo.Daily_File1 (
    date_val     VARCHAR(50),
    sunrise      VARCHAR(50),
    sunset       VARCHAR(50),
    Governorate  VARCHAR(100)
);

DROP TABLE IF EXISTS dbo.Daily_File2;
CREATE TABLE dbo.Daily_File2 (
    date_val     VARCHAR(50),
    sunrise      VARCHAR(50),
    sunset       VARCHAR(50),
    Governorate  VARCHAR(100)
);

BULK INSERT dbo.Daily_File1
FROM 'C:\AtmosX\atmos_x_outputs\Daily_1.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

BULK INSERT dbo.Daily_File2
FROM 'C:\AtmosX\atmos_x_outputs\Daily_2.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);
GO

/* ============================================================================
   STEP 2: Combine Batches (UNION ALL) & Standardize Date/Time Types
   ============================================================================ */

-- Combine Air Quality batches
DROP TABLE IF EXISTS dbo.All_Air_Quality_Data;
SELECT
    CAST([date] AS DATETIME2(0)) AS observation_time,
    pm10,
    pm2_5,
    carbon_monoxide,
    nitrogen_dioxide,
    ozone,
    us_aqi,
    dust,
    sulphur_dioxide,
    LTRIM(RTRIM(Governorate)) AS Governorate
INTO dbo.All_Air_Quality_Data
FROM (
    SELECT [date], pm10, pm2_5, carbon_monoxide, nitrogen_dioxide, ozone, us_aqi, dust, sulphur_dioxide, Governorate
    FROM dbo.AirQuality_File1
    UNION ALL
    SELECT [time], pm10, pm2_5, carbon_monoxide, nitrogen_dioxide, ozone, us_aqi, dust, sulphur_dioxide, Governorate
    FROM dbo.AirQuality_File2
) AS CombinedAQ;

-- Combine Weather batches
DROP TABLE IF EXISTS dbo.All_Weather_Data;
SELECT
    CAST([date] AS DATETIME2(0)) AS observation_time,
    temperature,
    relative_humidity,
    apparent_temperature,
    precipitation,
    weather_code,
    pressure_msl,
    surface_pressure,
    cloud_cover,
    vapour_pressure,
    wind_speed_10m,
    wind_speed,
    wind_direction_10m,
    wind_direction,
    wind_gusts,
    LTRIM(RTRIM(Governorate)) AS Governorate
INTO dbo.All_Weather_Data
FROM (
    SELECT
        [date], temperature, relative_humidity, apparent_temperature,
        precipitation, weather_code, pressure_msl, surface_pressure, cloud_cover,
        vapour_pressure, wind_speed_10m, wind_speed, wind_direction_10m, wind_direction,
        wind_gusts, Governorate
    FROM dbo.Weather_File1
    UNION ALL
    SELECT
        [time], temperature, relative_humidity, apparent_temperature,
        precipitation, weather_code, pressure_msl, surface_pressure, cloud_cover,
        vapour_pressure, wind_speed_10m, wind_speed, wind_direction_10m, wind_direction,
        wind_gusts, Governorate
    FROM dbo.Weather_File2
) AS CombinedWeather;

-- Combine Daily batches
DROP TABLE IF EXISTS dbo.All_Daily_Data;
SELECT
    CAST(date_val AS DATE) AS observation_date,
    sunrise,
    sunset,
    LTRIM(RTRIM(Governorate)) AS Governorate
INTO dbo.All_Daily_Data
FROM (
    SELECT date_val, sunrise, sunset, Governorate FROM dbo.Daily_File1
    UNION ALL
    SELECT date_val, sunrise, sunset, Governorate FROM dbo.Daily_File2
) AS CombinedDaily;
GO

/* ============================================================================
   STEP 3: Final Unified Environmental Dataset
   ============================================================================ */

DROP TABLE IF EXISTS dbo.Combined_Environmental_Data_Clean;
SELECT
    aq.Governorate,
    aq.observation_time,
    aq.pm10,
    aq.pm2_5,
    aq.carbon_monoxide,
    aq.nitrogen_dioxide,
    aq.ozone,
    aq.us_aqi,
    aq.dust,
    aq.sulphur_dioxide,
    w.temperature,
    w.relative_humidity,
    w.apparent_temperature,
    w.precipitation,
    w.weather_code,
    w.pressure_msl,
    w.surface_pressure,
    w.cloud_cover,
    w.vapour_pressure,
    w.wind_speed_10m,
    w.wind_speed,
    w.wind_direction_10m,
    w.wind_direction,
    w.wind_gusts,
    d.sunrise,
    d.sunset
INTO dbo.Combined_Environmental_Data_Clean
FROM dbo.All_Air_Quality_Data AS aq
LEFT JOIN dbo.All_Weather_Data AS w
    ON aq.Governorate = w.Governorate
   AND aq.observation_time = w.observation_time
LEFT JOIN dbo.All_Daily_Data AS d
    ON aq.Governorate = d.Governorate
   AND CAST(aq.observation_time AS DATE) = d.observation_date;
GO
