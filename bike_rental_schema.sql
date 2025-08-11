-- Bike Rental Management System - Database Schema

CREATE DATABASE IF NOT EXISTS bike_rental_db;
USE bike_rental_db;

-- Table: Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    registered_date DATE
);

-- Table: Bikes
CREATE TABLE Bikes (
    bike_id INT PRIMARY KEY AUTO_INCREMENT,
    model VARCHAR(100),
    category VARCHAR(50),
    hourly_rate DECIMAL(6,2),
    status VARCHAR(20) DEFAULT 'Available'
);

-- Table: Rentals
CREATE TABLE Rentals (
    rental_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    bike_id INT,
    rental_start DATETIME,
    rental_end DATETIME,
    total_amount DECIMAL(8,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (bike_id) REFERENCES Bikes(bike_id)
);

-- Table: Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    rental_id INT,
    payment_date DATE,
    amount DECIMAL(8,2),
    payment_method VARCHAR(50),
    FOREIGN KEY (rental_id) REFERENCES Rentals(rental_id)
);
