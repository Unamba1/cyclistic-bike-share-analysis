# cyclistic-bike-share-analysis
## Project Overview 
This project analyzes Cyclistic’s historical bike trip data to understand how casual
riders and annual members use the service differently. The goal is to derive actionable insights that
help convert casual riders into members, supporting Cyclistic’s growth strategy.

## Executive Summary
Analysis of 12 months of Cyclistic trip data revealed clear behavioral differences between casual riders and annual members. Members generated the majority of rides and exhibited consistent weekday commuting patterns, while casual riders took longer trips, rode more frequently on weekends, and concentrated around recreational and tourist-oriented locations. A clear seasonal pattern was observed, with casual ridership rising significantly during the summer, making summer a peak opportunity for engagement and membership conversion.

These findings suggest opportunities to increase membership conversion through targeted summer promotions, location-based advertising near leisure destinations, weekend-focused memberships for casual riders, and personalized savings estimates for those who frequently take long single rides or use full-day passes.

## Business Task 
**How do annual members and casual riders use Cyclistic bikes differently?** 
By answering this question, the marketing team can design targeted campaigns to convert casual 
riders into members, increasing revenue and customer loyalty.

## Tools & Technologies

- **PostgreSQL & SQL** – Data storage, cleaning, transformation, and analysis
- **Python (Pandas, psycopg2)** – Loading raw CSV data into PostgreSQL
- **Microsoft Excel** – Creating visualizations from query results
- **Microsoft PowerPoint** – Communicating findings and recommendations to stakeholders

## Dataset 
The dataset is Cyclistic’s historical trip data (provided by Motivate International Inc. under license). 
It includes:
- Ride ID, bike type, start/end time, start/end station name & ID, start/end coordinates, 
and member type (casual or member).
- Time period: 12 months (April 2025 – March 2026)
- Approx. 5.4 million rows after cleaning.

## Data Cleaning 
The raw data contained several quality issues. The cleaning process involved the following steps 
(detailed SQL code is in sql/01_clean_data.sql):
1. **Type conversion** – Converted started_at and ended_at columns from text to TIMESTAMP data type.
2. **Removing invalid rides** – Deleted rows where ended_at <= started_at (negative or zero duration) because these are physically impossible.
3. **Removing unrealistic ride durations** – Filtered out rides < 1 minute and > 24 hours. Rides shorter than one minute typically represent accidental activations or immediate cancellations, while rides longer than 24 hours likely indicate forgotten or unresolved trips, lost bikes, or system errors. Neither reflects genuine, intentional bike usage.
4. **Feature engineering** – Added new columns: ride duration (minutes), ride date, hour of day, day of week (name and number), month (name and number), season (Spring, Summer, Fall, Winter).
5. **Indexing** – Created index on frequently filtered column (member_casual) to speed up query performance.

All cleaning and transformation steps are fully reproducible using the SQL script provided in the sql/ folder.

## Analysis 
The analysis compared casual and member behavior across several dimensions. 
Key SQL queries are stored in separate files:
- 02_summary_stats.sql – Overall and 
group‑wise statistics (counts, averages, percentiles).
- 03_temporal_analysis.sql – Patterns by hour, 
day of week, and season.
- 04_station_analysis.sql – Top stations for casual 
riders vs. members.
- 05_bike_type_analysis.sql – Preferences for classic and electric bikes.

## Key Findings
1. Casual riders take longer and more leisure-focused trips.
2. Members ride more consistently during weekdays for commuting.
3. Casual riders demand rises sharply during weekends and summer.
4. A large portion of members are 9-5ers who use bikes to commute to work, while casual usage is more evening-oriented.
5. Members generate significant more total rides than casual riders.
6. Electric bikes are the preferred choice for both rider groups.
7. Casual trips cluster around tourist and recreational areas.
8. Member rides are more concentrated around business district, residential/commercial zones and commuter-connected areas.

## Recommendations
1. **Summer Campaigns**: Launch targeted summer marketing campaigns at popular recreational and tourist-heavy
stations to advertise membership deals to casual riders.

2. **Weekend Membership**: Introduce a Friday–Sunday discounted membership with health tracking and weekend ride challenges to encourage recurring usage and membership adoption.

3. **Savings-Based Upsell**: Target casual riders with long single-ride trips or frequent full-day pass usage, 
providing personalized annual membership savings estimates.

## How to Run 
1. **Set up PostgreSQL** – Install PostgreSQL and create a database (e.g., cyclistic). 
2. **Load raw data** – Use the provided Python script scripts/load_data.py to read the CSV files and insert them into the tripdata table in PostgreSQL.
3. **Run cleaning script** – Execute 01_clean_data.sql to create the cleaned table cleaned_tripdata with all derived columns.
4. **Run analysis scripts** – Execute the remaining SQL files in order (02_summary_stats.sql through 05_bike_type.sql).
5. **Export results to Excel** – Use any PostgreSQL client (pgAdmin, DBeaver, or Excel’s “Get Data from PostgreSQL”) to export each query result as an Excel file. Save them in the exports/ folder.
6. **Create charts in Excel** – Open each Excel file and create the necessary charts (bar charts, line graphs, heatmaps).
7. **Embed charts to PowerPoint** – In PowerPoint, insert the Excel charts as embedded objects. Add narrative text and final insights.
8. **Save presentation** – presentation/Cyclistic_Bike_Share_Analysis.pptx

## Project Structure

```text
cyclistic-bike-share-analysis/
│
├── data/
│   ├── sample_processed.csv
│   └── sample_raw.csv
│
├── exports/
│   ├── charts/
│   └── tables/
│
├── presentation/
│   └── Cyclistic_Bike_Share_Analysis_Presentation.pptx
│
├── scripts/
│   └── load_data.py
│
├── sql/
│   ├── 01_clean_data.sql
│   ├── 02_summary_stats.sql
│   ├── 03_temporal_analysis.sql
│   ├── 04_station_analysis.sql
│   └── 05_bike_type_analysis.sql
│
├── .env.example
├── .gitattributes
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt