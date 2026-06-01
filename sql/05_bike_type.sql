--bike type 
SELECT
    member_casual,
    COUNT(CASE WHEN rideable_type = 'classic_bike' THEN 1 END) AS classic_bike,
	COUNT (CASE WHEN rideable_type = 'electric_bike' THEN 1 END) AS electric_bike
FROM cleaned_tripdata
GROUP BY member_casual
ORDER BY member_casual;