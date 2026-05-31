--hourly 
SELECT
    ride_hour,
	COUNT(CASE WHEN member_casual = 'member' THEN 1 END) AS member,
	COUNT(CASE WHEN member_casual = 'casual' THEN 1 END) AS casual	
FROM cleaned_tripdata
GROUP BY ride_hour
ORDER BY ride_hour;


--daily pattern
SELECT
    day_name,
	COUNT(CASE WHEN member_casual = 'member' THEN 1 END) AS member,
	COUNT(CASE WHEN member_casual = 'casual' THEN 1 END) AS casual
FROM cleaned_tripdata
GROUP BY day_of_week, day_name
ORDER BY day_of_week;


--seasonal
SELECT
	member_casual,
	COUNT(CASE WHEN season = 'Fall' THEN 1 END) AS fall,
	COUNT(CASE WHEN season = 'Spring' THEN 1 END) AS spring,
	COUNT(CASE WHEN season = 'Summer' THEN 1 END) AS summer,
	COUNT(CASE WHEN season = 'Winter' THEN 1 END) AS winter
FROM cleaned_tripdata
GROUP BY member_casual
ORDER BY member_casual;