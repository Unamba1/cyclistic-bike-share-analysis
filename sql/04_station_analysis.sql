--frequent locations
(
SELECT
	member_casual,
	start_lat,
	start_lng,
	COUNT(*) AS rides
FROM cleaned_tripdata
WHERE member_casual = 'casual'
GROUP BY member_casual, start_lat, start_lng
ORDER BY rides DESC
LIMIT 10
)
UNION ALL
(
SELECT
	member_casual,
	start_lat,
	start_lng,
	COUNT(*) AS rides
FROM cleaned_tripdata
WHERE member_casual = 'member'
GROUP BY member_casual, start_lat, start_lng
ORDER BY rides DESC
LIMIT 10
);