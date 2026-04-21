CREATE DATABASE hotel_db;
USE hotel_db;
CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(50)
);
CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(50),
    price_per_night DECIMAL(10, 2),
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);
INSERT INTO hotels VALUES (1, 'Khách sạn A'), (2, 'Khách sạn B');
INSERT INTO rooms VALUES 
(1, 1, 'Phòng Đơn', 500000),
(2, 1, 'Phòng Đôi', 800000),
(3, 2, 'Phòng Vip', 1200000),
(4, 2, 'Phòng Tiêu chuẩn', 600000);
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id,room_name;