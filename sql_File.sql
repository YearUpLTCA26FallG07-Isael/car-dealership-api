CREATE DATABASE IF NOT EXISTS car_dealership;

USE car_dealership;

CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE vehicles (
    vin INT PRIMARY KEY,
    year INT NOT NULL,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    vehicle_type VARCHAR(50),
    color VARCHAR(50),
    odometer INT,
    price DECIMAL(12, 2),
    sold BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory (
    dealership_id INT,
    vin INT,
    PRIMARY KEY (dealership_id, vin),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (vin) REFERENCES vehicles(vin)
);

CREATE TABLE sales_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    vin INT NOT NULL,
    contract_date DATE NOT NULL,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    total_price DECIMAL(12, 2),
    financed BOOLEAN,
    monthly_payment DECIMAL(12, 2),
    FOREIGN KEY (vin) REFERENCES vehicles(vin)
);

CREATE TABLE lease_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    vin INT NOT NULL,
    contract_date DATE NOT NULL,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    total_price DECIMAL(12, 2),
    monthly_payment DECIMAL(12, 2),
    FOREIGN KEY (vin) REFERENCES vehicles(vin)
);