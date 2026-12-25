-- DAY 08 Set 02 Task 01
-- Name: Vishrudh N
-- Batch: 9
CREATE DATABASE airline_seat_booking;
USE airline_seat_booking;
CREATE TABLE passengers (passenger_id INT PRIMARY KEY, passenger_name VARCHAR(100) NOT NULL) ENGINE=InnoDB;
CREATE TABLE flights (flight_id INT PRIMARY KEY, flight_number VARCHAR(20) NOT NULL, source_city VARCHAR(50), destination_city VARCHAR(50)) ENGINE=InnoDB;
CREATE TABLE seats (seat_id INT PRIMARY KEY, flight_id INT NOT NULL, seat_number VARCHAR(10) NOT NULL, status ENUM('Available','Booked') NOT NULL DEFAULT 'Available', UNIQUE(flight_id,seat_number), FOREIGN KEY(flight_id) REFERENCES flights(flight_id)) ENGINE=InnoDB;
CREATE TABLE bookings (booking_id INT AUTO_INCREMENT PRIMARY KEY, passenger_id INT NOT NULL, seat_id INT NOT NULL UNIQUE, fare DECIMAL(10,2) NOT NULL CHECK(fare>0), booking_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(passenger_id) REFERENCES passengers(passenger_id), FOREIGN KEY(seat_id) REFERENCES seats(seat_id)) ENGINE=InnoDB;
INSERT INTO passengers VALUES (1,'Arun'),(2,'Priya'),(3,'Karthik'),(4,'Divya'),(5,'Vijay'),(6,'Meena'),(7,'Sathish'),(8,'Ramesh'),(9,'Kavitha'),(10,'Suresh');
INSERT INTO flights VALUES (1,'AI101','Coimbatore','Chennai'),(2,'AI102','Chennai','Delhi'),(3,'AI103','Coimbatore','Mumbai');
INSERT INTO seats VALUES
(1,1,'11A','Booked'),
(2,1,'11B','Booked'),
(3,1,'12A','Booked'),
(4,1,'12B','Booked'),
(5,1,'13A','Available'),
(6,1,'13B','Available'),
(7,1,'14A','Available'),
(8,1,'14B','Available'),
(9,1,'15A','Available'),
(10,1,'15B','Available'),
(11,2,'11A','Booked'),
(12,2,'11B','Booked'),
(13,2,'12A','Booked'),
(14,2,'12B','Booked'),
(15,2,'13A','Available'),
(16,2,'13B','Available'),
(17,2,'14A','Available'),
(18,2,'14B','Available'),
(19,2,'15A','Available'),
(20,2,'15B','Available'),
(21,3,'11A','Booked'),
(22,3,'11B','Booked'),
(23,3,'12A','Booked'),
(24,3,'12B','Booked'),
(25,3,'13A','Available'),
(26,3,'13B','Available'),
(27,3,'14A','Available'),
(28,3,'14B','Available'),
(29,3,'15A','Available'),
(30,3,'15B','Available');
INSERT INTO bookings (passenger_id,seat_id,fare) VALUES
(1,1,6000),
(2,2,6000),
(3,3,4500),
(4,4,3000),
(5,11,9000),
(6,12,7500),
(7,13,7500),
(8,14,5000),
(9,21,8000),
(10,22,8000),
(1,23,6000),
(2,24,4000);
SHOW TABLES;
SELECT * FROM seats;
SELECT * FROM bookings;
SELECT status, COUNT(*) AS total FROM seats GROUP BY status;
