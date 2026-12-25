-- DAY 08 Set 02 Task 01
-- Name: Vishrudh N
-- Batch: 9
USE airline_seat_booking;
DROP PROCEDURE IF EXISTS book_seat;
DELIMITER //
CREATE PROCEDURE book_seat(IN p_passenger_id INT, IN p_seat_id INT, IN p_fare DECIMAL(10,2))
BEGIN
    DECLARE seat_status VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT status INTO seat_status FROM seats
    WHERE seat_id = p_seat_id FOR UPDATE;
    IF seat_status = 'Available' THEN
        INSERT INTO bookings(passenger_id, seat_id, fare)
        VALUES(p_passenger_id, p_seat_id, p_fare);
        UPDATE seats SET status = 'Booked' WHERE seat_id = p_seat_id;
        COMMIT;
        SELECT 'Booking successful' AS message;
    ELSE
        ROLLBACK;
        SELECT 'Seat unavailable' AS message;
    END IF;
END //
DELIMITER ;
-- Original Task 01 call (already executed; use fresh sample data to repeat).
-- CALL book_seat(5, 5, 5000);
SELECT b.booking_id, p.passenger_name, f.flight_number, s.seat_number, b.fare, s.status
FROM bookings b JOIN passengers p ON b.passenger_id = p.passenger_id
JOIN seats s ON b.seat_id = s.seat_id JOIN flights f ON s.flight_id = f.flight_id
WHERE s.seat_id = 5;

-- DAY 08 Set 02 Task 02
-- Name: Vishrudh N
-- Batch: 9
-- Two independent connections required. Run the following commented steps
-- separately, in order. Seat 7 is an example; confirm it is available first.
-- Both sessions: USE airline_seat_booking; SELECT CONNECTION_ID();
-- Session A:
-- START TRANSACTION;
-- SELECT * FROM seats WHERE seat_id = 7 FOR UPDATE;
-- Confirm status is Available; otherwise ROLLBACK and choose another seat.
-- Session B (while A holds the lock):
-- CALL book_seat(7, 7, 5500);
-- Session A (while B waits):
-- INSERT INTO bookings(passenger_id, seat_id, fare) VALUES(6, 7, 5500);
-- UPDATE seats SET status = 'Booked' WHERE seat_id = 7;
-- COMMIT;
-- Expected: B resumes and returns Seat unavailable.
-- Actual earlier attempt: passenger 7 booked seat 6; duplicate insert rejected.
SELECT * FROM bookings WHERE seat_id = 6;
