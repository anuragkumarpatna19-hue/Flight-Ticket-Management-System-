CREATE DATABASE IF NOT EXISTS flight_management_system;
USE flight_management_system;

CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS flights (
    id INT PRIMARY KEY AUTO_INCREMENT,
    source VARCHAR(80) NOT NULL,
    destination VARCHAR(80) NOT NULL,
    time VARCHAR(40) NOT NULL,
    price DOUBLE NOT NULL
);

CREATE TABLE IF NOT EXISTS passengers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(80) NOT NULL,
    age INT NOT NULL,
    passport VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    flight_id INT NOT NULL,
    passenger_id INT NOT NULL,
    travel_date VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (flight_id) REFERENCES flights(id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(id)
);

INSERT IGNORE INTO users (id, username, password, role) VALUES
(1, 'admin', 'admin123', 'ADMIN'),
(2, 'customer1', 'cust1234', 'CUSTOMER');

INSERT IGNORE INTO flights (id, source, destination, time, price) VALUES
(101, 'Delhi', 'Dubai', '10-04-2026 09:45', 18500.00),
(102, 'Mumbai', 'Singapore', '11-04-2026 14:20', 22400.00),
(103, 'Bengaluru', 'London', '12-04-2026 22:10', 48600.00),
(104, 'Chennai', 'Tokyo', '14-04-2026 06:15', 51200.00);

INSERT IGNORE INTO passengers (id, name, age, passport) VALUES
(201, 'Rohan Sharma', 29, 'N1234567'),
(202, 'Ananya Roy', 26, 'P8765432');

INSERT IGNORE INTO bookings (id, user_id, flight_id, passenger_id, travel_date, status) VALUES
(301, 2, 101, 201, '15-04-2026', 'BOOKED'),
(302, 2, 102, 202, '17-04-2026', 'BOOKED');
