--null checks
SELECT
    COUNT(*) AS number_of_rides,
	COUNT(DISTINCT ride_id) AS unique_rides,   
    COUNT(*) - COUNT(DISTINCT ride_id) AS duplicate_ride_ids,
    COUNT(*) FILTER(WHERE ride_id IS NULL) AS null_ride_id,
	COUNT(*) FILTER(WHERE rideable_type IS NULL) AS null_ride_type,
	COUNT(*) FILTER(WHERE start_station_name IS NULL OR end_station_name IS NULL) AS null_location_names,
	COUNT(*) FILTER(
	    WHERE (start_station_name IS NULL AND start_station_id IS NOT NULL) 
	       OR (end_station_name IS NULL AND end_station_id IS NOT NULL)
		   ) AS name_null_id_present,
    COUNT(*) FILTER(WHERE started_at IS NULL OR ended_at IS NULL) AS null_duration,
	AVG(EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60) AS avg_duration,
	MIN(EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60) AS minimum_duration,
	PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60) AS median_duration,
	MAX(EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60) AS maximum_duration
FROM tripdata;


--invalid ride checks
SELECT *
FROM tripdata
WHERE ended_at <= started_at;


--ride duration distribution check
SELECT 
    MAX(EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60),
    PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60),
    PERCENTILE_CONT(0.99) WITHIN GROUP (ORDER BY EXTRACT(EPOCH FROM (ended_at::TIMESTAMP - started_at::TIMESTAMP)) / 60)
FROM tripdata;


--table creation
CREATE TABLE cleaned_tripdata AS
SELECT *
FROM tripdata
WHERE started_at < ended_at;


--feature engineering(altering & adding columns)
ALTER TABLE cleaned_tripdata 
    ALTER COLUMN started_at TYPE TIMESTAMP USING started_at::TIMESTAMP,
    ALTER COLUMN ended_at TYPE TIMESTAMP USING ended_at::TIMESTAMP,
    ADD COLUMN ride_date DATE,
    ADD COLUMN ride_hour INTEGER,
    ADD COLUMN day_of_week INTEGER,
    ADD COLUMN day_name VARCHAR(20),
    ADD COLUMN ride_month INTEGER,
    ADD COLUMN month_name VARCHAR(20),
    ADD COLUMN season VARCHAR(10),
    ADD COLUMN ride_length_minutes NUMERIC(10,2),
	ADD COLUMN day_type VARCHAR(10);


--feature engineering(populate columns)
UPDATE cleaned_tripdata SET 
    ride_date = DATE(started_at),
    ride_hour = EXTRACT(HOUR FROM started_at),
    day_of_week = EXTRACT(DOW FROM started_at),
    day_name = TRIM(TO_CHAR(started_at, 'Day')),
    ride_month = EXTRACT(MONTH FROM started_at),
    month_name = TRIM(TO_CHAR(started_at, 'Month')),
	day_type = CASE
	      WHEN EXTRACT(DOW FROM started_at) IN (0,6) THEN 'Weekend' 
          ELSE 'Weekday' 
    END,
    season = CASE 
        WHEN EXTRACT(MONTH FROM started_at) BETWEEN 3 AND 5 THEN 'Spring'
        WHEN EXTRACT(MONTH FROM started_at) BETWEEN 6 AND 8 THEN 'Summer'
        WHEN EXTRACT(MONTH FROM started_at) BETWEEN 9 AND 11 THEN 'Fall'
        ELSE 'Winter'
    END,
    ride_length_minutes = ROUND(EXTRACT(EPOCH FROM (ended_at - started_at))/60, 2);


--outlier removal
DELETE FROM cleaned_tripdata
WHERE ride_length_minutes < 1 OR ride_length_minutes > 1440;


--indexing
CREATE INDEX IF NOT EXISTS idx_member_casual ON cleaned_tripdata(member_casual);