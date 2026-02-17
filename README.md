WattWatch: Analyzing Urban Energy Consumption for Smarter Cities
Project Overview

WattWatch is a data-driven urban analytics project focused on analyzing energy consumption patterns in a smart city. Using SQL for data exploration and Power BI/Excel for visualization, the project identifies energy usage trends, inefficiencies, outage patterns, and opportunities for improving sustainability and infrastructure reliability.

The objective of this project is to transform raw smart meter data into meaningful insights that can support better urban energy planning and decision-making.

Dataset Description

File Name: SmartCityEnergy.csv

The dataset contains smart meter readings across multiple city zones.

Columns:

MeterID – Unique identifier for each smart meter

Zone – City zone (North, South, Central, East, West)

ConsumerType – Residential, Commercial, Industrial

Date – Reading date

EnergyConsumed_kWh – Total energy consumed in kilowatt-hours

PeakUsage_kWh – Maximum hourly energy usage

OutageMinutes – Power outage duration in minutes

MeterStatus – Active or Faulty

TariffRate – Price per kWh

Tools Used

MySQL Workbench – For SQL-based data analysis

Power BI / Excel – For dashboard creation and visualization

CSV Dataset – Generated and analyzed

Part 1 – SQL-Based Analysis

The following analytical tasks were performed using SQL:

Calculated total and average daily energy consumption by zone.

Identified top 5 highest energy-consuming consumers by type.

Analyzed monthly trends in energy consumption across zones.

Computed average estimated cost per zone (EnergyConsumed × TariffRate).

Listed meters with highest number of faults or outage minutes.

Determined zones with lowest energy efficiency (high usage and frequent outages).

Compared peak usage patterns between weekdays and weekends.

All SQL queries are included in:
SmartCity_SQL.sql

Part 2 – Dashboard Development

A dashboard was created using SQL results or the full dataset with the following components:

Visualizations Included:

Geo Heatmap – Energy usage by Zone

Line Chart – Monthly kWh consumption trends

Bar Graph – Energy usage by ConsumerType

KPI Cards:

Total Consumption

Average Peak Usage

Total Outage Minutes

Total Estimated Cost

Interactive Features:

Slicers for Zone, ConsumerType, and Date Range

Conditional formatting to highlight meter health and outage severity

Dashboard file:
WattWatchDashboard.pbix 
Key Insights

Certain zones act as energy hotspots due to high industrial and commercial demand.

Industrial consumers are the highest contributors to overall energy consumption.

Peak demand is higher on weekdays compared to weekends.

Some zones show both high consumption and high outage minutes, indicating infrastructure strain.

Predictive monitoring and infrastructure upgrades are recommended in high-risk zones.

Detailed insights are documented in:
EnergyFindings.txt

Project Outcomes

This project demonstrates how structured data analysis and visualization tools can:

Identify inefficiencies in urban energy systems

Support evidence-based decision making

Improve power reliability planning

Encourage sustainable energy management strategies
