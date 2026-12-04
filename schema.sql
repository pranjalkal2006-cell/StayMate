
CREATE DATABASE IF NOT EXISTS staymate_db;
USE staymate_db;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE `hostels` (
  `hostel_id` int(11) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `city` varchar(50) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `rent` decimal(10,2) NOT NULL,
  `room_type` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `total_seats` int(11) DEFAULT 1,
  `available_seats` int(11) DEFAULT 1,
  `status` enum('Available','Full') DEFAULT 'Available',
  PRIMARY KEY (`hostel_id`),
  KEY `owner_id` (`owner_id`),
  CONSTRAINT `hostels_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 ;

SHOW CREATE TABLE bookings;
SHOW CREATE TABLE facilities;
SHOW CREATE TABLE hostel_facilities;
SHOW CREATE TABLE hostel_images;
SHOW CREATE TABLE reviews;
SHOW CREATE TABLE users;
SHOW CREATE TABLE wishlist;

SET FOREIGN_KEY_CHECKS = 1;