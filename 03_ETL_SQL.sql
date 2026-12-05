--هنا عملنا داتا بيز ورفعنا فيها ال Air Quality
create database AirQualityDB;

use AirQualityDB;

CREATE TABLE AirQuality_File1 (
    date VARCHAR(50),
    pm10 FLOAT,
    pm2_5 FLOAT,
    carbon_monoxide FLOAT,
    nitrogen_dioxide FLOAT,
    ozone FLOAT,
    us_aqi FLOAT,
    dust FLOAT,
    sulphur_dioxide FLOAT,
    Governorate VARCHAR(100)
);

CREATE TABLE AirQuality_File2 (
    time VARCHAR(50),
    pm10 FLOAT,
    pm2_5 FLOAT,
    carbon_monoxide FLOAT,
    nitrogen_dioxide FLOAT,
    ozone FLOAT,
    us_aqi FLOAT,
    dust FLOAT,
    sulphur_dioxide FLOAT,
    Governorate VARCHAR(100)
);

BULK INSERT AirQuality_File1
FROM 'C:\Users\connnect\Downloads\Air Quality_1 (1) (1).csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);
BULK INSERT AirQuality_File2
FROM 'C:\Users\connnect\Downloads\Air Quality_2 (1).csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

--////////////////////////////////////////////////////////////////////////////////////////////--

--هنا عملنا جدولين عشان نرفعوا فيها ال weather 
CREATE TABLE Weather_File1 (
    date VARCHAR(50),
    temperature FLOAT,
    relative_humidity FLOAT,
    apparent_temperature FLOAT,
    precipitation FLOAT,
    weather_code FLOAT,
    pressure_msl FLOAT,
    surface_pressure FLOAT,
    cloud_cover FLOAT,
    vapour_pressure FLOAT,
    wind_speed_10m FLOAT,
    wind_speed FLOAT,
    wind_direction_10m FLOAT,
    wind_direction FLOAT,
    wind_gusts FLOAT,
    Governorate VARCHAR(100)
);

CREATE TABLE Weather_File2 (
    time VARCHAR(50), 
    temperature FLOAT,
    relative_humidity FLOAT,
    apparent_temperature FLOAT,
    precipitation FLOAT,
    weather_code FLOAT,
    pressure_msl FLOAT,
    surface_pressure FLOAT,
    cloud_cover FLOAT,
    vapour_pressure FLOAT,
    wind_speed_10m FLOAT,
    wind_speed FLOAT,
    wind_direction_10m FLOAT,
    wind_direction FLOAT,
    wind_gusts FLOAT,
    Governorate VARCHAR(100)
);
-- هنا حطينا لينك الملفات اللى هتترفع
BULK INSERT Weather_File1
FROM 'C:\Users\connnect\Downloads\Weather_1-1.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

BULK INSERT Weather_File2
FROM 'C:\Users\connnect\Downloads\Weather_2-1 (1).csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

--/////////////////////////////////////////////////////////////////////////////////--

--هنا عملنا جدولين عشان نرفعوا فيها ال daily 
CREATE TABLE Daily_File1 (
    date_val VARCHAR(50),
    sunrise VARCHAR(50),
    sunset VARCHAR(50),
    Governorate VARCHAR(100)
);

DROP TABLE IF EXISTS Daily_File2;

CREATE TABLE Daily_File2 (
    date_val VARCHAR(50),
    sunrise VARCHAR(50),
    sunset VARCHAR(50),
    Governorate VARCHAR(100)
);
-- هنا حطينا لينك الملفات اللى هتترفع
BULK INSERT Daily_File1
from 'C:\Users\connnect\Downloads\Daily_1.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);

BULK INSERT Daily_File2
FROM 'C:\Users\connnect\Downloads\Daily_2.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2
);
--******************************************************************************--

--هنا بنضموا جدولين ال air quality ونخلوهم فى جدول واحد
SELECT 
    date AS observation_time, 
    pm10, 
    pm2_5, 
    carbon_monoxide, 
    nitrogen_dioxide, 
    ozone, 
    us_aqi, 
    dust, 
    sulphur_dioxide, 
    Governorate
INTO All_Air_Quality_Data
FROM (
    SELECT date, pm10, pm2_5, carbon_monoxide, nitrogen_dioxide, ozone, us_aqi, dust, sulphur_dioxide, Governorate FROM AirQuality_File1
    UNION ALL
    SELECT time, pm10, pm2_5, carbon_monoxide, nitrogen_dioxide, ozone, us_aqi, dust, sulphur_dioxide, Governorate FROM AirQuality_File2
) AS CombinedData
ORDER BY Governorate ASC, observation_time ASC;
--/////////////////////////////////////////////////////////////////////////////////--
--هنا بنضموا جدولين ال weather ونخلوهم فى جدول واحد
SELECT *
INTO All_Weather_Data
FROM (
    SELECT 
        date AS observation_time, temperature, relative_humidity, apparent_temperature, 
        precipitation, weather_code, pressure_msl, surface_pressure, cloud_cover, 
        vapour_pressure, wind_speed_10m, wind_speed, wind_direction_10m, wind_direction, 
        wind_gusts, Governorate 
    FROM Weather_File1
    
    UNION ALL
    
    SELECT 
        time AS observation_time, temperature, relative_humidity, apparent_temperature, 
        precipitation, weather_code, pressure_msl, surface_pressure, cloud_cover, 
        vapour_pressure, wind_speed_10m, wind_speed, wind_direction_10m, wind_direction, 
        wind_gusts, Governorate 
    FROM Weather_File2
) AS CombinedWeather
ORDER BY Governorate ASC, observation_time ASC;
--//////////////////////////////////////////////////////--

--هنا بنضموا جدولين ال daily ونخلوهم فى جدول واحد
SELECT *
INTO All_Daily_Data
FROM (
    SELECT date_val AS observation_date, sunrise, sunset, Governorate FROM Daily_File1
    UNION ALL
    SELECT date_val AS observation_date, sunrise, sunset, Governorate FROM Daily_File2
) AS CombinedDaily
ORDER BY Governorate ASC, observation_date ASC;


/* =========================================================================
   STEP 4: الدمج النهائي في Combined_Environmental_Data_Clean
   ========================================================================= */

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
    COALESCE(
        d.sunrise, 
        FIRST_VALUE(d.sunrise) OVER (PARTITION BY aq.Governorate ORDER BY aq.observation_time)
    ) AS sunrise,
    COALESCE(
        d.sunset, 
        FIRST_VALUE(d.sunset) OVER (PARTITION BY aq.Governorate ORDER BY aq.observation_time)
    ) AS sunset
INTO dbo.Combined_Environmental_Data_Clean
FROM dbo.All_Air_Quality_Data AS aq
LEFT JOIN dbo.All_Weather_Data AS w 
    ON aq.Governorate = w.Governorate
    AND aq.observation_time = w.observation_time
LEFT JOIN dbo.All_Daily_Data AS d 
    ON aq.Governorate = d.Governorate
    AND CAST(aq.observation_time AS DATE) = d.observation_date;
