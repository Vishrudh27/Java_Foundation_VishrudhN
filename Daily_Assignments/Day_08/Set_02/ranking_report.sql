-- DAY 08 Set 02 Task 03
-- Name: Vishrudh N
-- Batch: 9
USE airline_seat_booking;
SELECT f.flight_number, p.passenger_name, b.fare,
       RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare DESC) AS fare_rank,
       DENSE_RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare DESC) AS dense_rank_value
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN seats s ON b.seat_id = s.seat_id
JOIN flights f ON s.flight_id = f.flight_id
ORDER BY f.flight_id, b.fare DESC;

-- DAY 08 Set 02 Task 04
-- Name: Vishrudh N
-- Batch: 9
WITH ranked_passengers AS (
    SELECT f.flight_id, f.flight_number, p.passenger_name, b.booking_id, b.fare,
           RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare DESC) AS fare_rank,
           DENSE_RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare DESC) AS dense_rank_value
    FROM bookings b
    JOIN passengers p ON b.passenger_id = p.passenger_id
    JOIN seats s ON b.seat_id = s.seat_id
    JOIN flights f ON s.flight_id = f.flight_id
)
SELECT flight_number, passenger_name, fare, fare_rank, dense_rank_value,
       SUM(fare) OVER (PARTITION BY flight_id ORDER BY fare DESC, booking_id
                      ROWS UNBOUNDED PRECEDING) AS running_revenue
FROM ranked_passengers
ORDER BY flight_id, fare DESC, booking_id;

-- DAY 08 Set 02 Task 05
-- Name: Vishrudh N
-- Batch: 9
SELECT f.flight_number, p.passenger_name, b.fare,
       (SELECT AVG(b2.fare) FROM bookings b2
        JOIN seats s2 ON b2.seat_id = s2.seat_id
        WHERE s2.flight_id = s.flight_id) AS average_fare
FROM bookings b
JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN seats s ON b.seat_id = s.seat_id
JOIN flights f ON s.flight_id = f.flight_id
WHERE b.fare > (SELECT AVG(b2.fare) FROM bookings b2
                JOIN seats s2 ON b2.seat_id = s2.seat_id
                WHERE s2.flight_id = s.flight_id)
ORDER BY f.flight_number, b.fare DESC;
