Create database smartcity_db;
use smartcity_db;

Select * from smartcityenergy;

-- Total and Average Daily Energy Consumption by Zone

SELECT 
    Zone,
    SUM(EnergyConsumed_kWh) AS TotalEnergy,
    AVG(EnergyConsumed_kWh) AS AvgEnergy
FROM SmartCityEnergy
GROUP BY Zone;

-- Top 5 Highest Energy-Consuming Users by Type

SELECT 
    ConsumerType,
    MeterID,
    SUM(EnergyConsumed_kWh) AS TotalConsumption
FROM SmartCityEnergy
GROUP BY ConsumerType, MeterID
ORDER BY TotalConsumption DESC
LIMIT 5;

-- Monthly Trend of Consumption Across Zones

SELECT 
    Zone,
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    SUM(EnergyConsumed_kWh) AS MonthlyConsumption
FROM SmartCityEnergy
GROUP BY Zone, Month
ORDER BY Month;

-- Average Cost per Zone

SELECT 
    Zone,
    AVG(EnergyConsumed_kWh * TariffRate) AS AvgCost
FROM SmartCityEnergy
GROUP BY Zone;

-- List Meters with Highest Faults/Outages

SELECT 
    MeterID,
    SUM(OutageMinutes) AS TotalOutage,
    COUNT(CASE WHEN MeterStatus = 'Faulty' THEN 1 END) AS FaultCount
FROM SmartCityEnergy
GROUP BY MeterID
ORDER BY TotalOutage DESC
LIMIT 10;

-- Zones with Lowest Energy Efficiency

SELECT 
    Zone,
    AVG(EnergyConsumed_kWh) AS AvgUsage,
    AVG(OutageMinutes) AS AvgOutage
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY AvgUsage DESC, AvgOutage DESC;

-- Weekday vs Weekend Peak Usage

SELECT 
    CASE 
        WHEN DAYOFWEEK(Date) IN (1,7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS DayType,
    AVG(PeakUsage_kWh) AS AvgPeakUsage
FROM SmartCityEnergy
GROUP BY DayType;


