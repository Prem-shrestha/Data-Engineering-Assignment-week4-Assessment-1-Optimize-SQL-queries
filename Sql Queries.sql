-- REPLACE SELECT * with Required Columns

-- Original Query

SELECT *
FROM rides
WHere pickup_city = 'Kathmandu';

-- Optimized Query

SELECT
ride_id,
driver_name,
pickup_city,
dropoff_city,
fare_amount

From rides
WHERE pickup_city = 'Kathmandu';

-- Run EXPLAIN ANALYZE Before Indexing

EXPLAIN ANALYZE

SELECT
    ride_id,
	driver_name,
	pickup_city,
	dropoff_city,
	fare_amount

	From rides
	WHERE pickup_city = 'Kathmandu';


-- Create an index on the city column

CREATE INDEX idx_rides_pickup_city
ON rides (pickup_city);

ANALYZE rides;

-- Run EXPLAIN ANALYZE after indexing

EXPLAIN ANALYZE
SELECT
ride_id,
driver_name,
pickup_city,
dropoff_city,
fare_amount

FROM rides
WHERE pickup_city = 'Kathmandu';

-- 
