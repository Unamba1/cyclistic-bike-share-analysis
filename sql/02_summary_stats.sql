--overall summary
SELECT
	COUNT(*) AS total_rides,
    COUNT(DISTINCT ride_id) AS unique_rides,
	MIN(started_at) AS earliest_ride,
	MAX(started_at) AS latest_ride,
	ROUND(AVG(ride_length_minutes),2) AS avg_ride_minutes,
	ROUND(MIN(ride_length_minutes),2) AS min_ride_minutes,
	ROUND(MAX(ride_length_minutes),2) AS max_ride_minutes,
	ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ride_length_minutes)::numeric, 2) AS median_ride_minutes
FROM cleaned_tripdata;


--user type summary
SELECT
    member_casual,
	COUNT(*) number_of_rides,
	ROUND(AVG(ride_length_minutes), 2) AS avg_duration_min,
	ROUND(MIN(ride_length_minutes), 2) AS minimum_duration_min,
	ROUND(MAX(ride_length_minutes), 2) AS maximum_duration_min,
	ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY ride_length_minutes)::numeric, 2) 
	AS median_ride_minutes,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percentage_of_rides
FROM cleaned_tripdata
GROUP BY member_casual;