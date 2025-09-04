-- MySQL Database Setup for Auto-Bidding Application
-- Run these commands in MySQL command line or MySQL Workbench

-- Create database
CREATE DATABASE IF NOT EXISTS auto_bidding;

-- Use the database
USE auto_bidding;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample users for testing
INSERT INTO users (username, password, email, full_name) VALUES
('admin', 'admin123', 'admin@autobidding.com', 'Administrator'),
('john_doe', 'password123', 'john@example.com', 'John Doe'),
('jane_smith', 'mypassword', 'jane@example.com', 'Jane Smith'),
('testuser', 'test123456', 'test@example.com', 'Test User'),
('demo', 'demo123456', 'demo@autobidding.com', 'Demo User');

-- Create bidding items table (for future use)
CREATE TABLE IF NOT EXISTS bidding_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    starting_price DECIMAL(10,2) NOT NULL,
    current_price DECIMAL(10,2) NOT NULL,
    end_time DATETIME NOT NULL,
    created_by INT,
    status ENUM('active', 'ended', 'cancelled') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id)
);

-- Create bids table (for future use)
CREATE TABLE IF NOT EXISTS bids (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT NOT NULL,
    user_id INT NOT NULL,
    bid_amount DECIMAL(10,2) NOT NULL,
    bid_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (item_id) REFERENCES bidding_items(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Insert sample bidding items
INSERT INTO bidding_items (title, description, starting_price, current_price, end_time, created_by) VALUES
('Vintage Watch', 'Beautiful vintage watch from 1950s', 100.00, 150.00, '2024-12-31 23:59:59', 1),
('Antique Vase', 'Rare antique vase with intricate designs', 200.00, 250.00, '2024-12-30 18:00:00', 1),
('Classic Car Model', 'Die-cast model of 1967 Mustang', 50.00, 75.00, '2024-12-29 20:00:00', 2);

-- Show tables and data
SHOW TABLES;
SELECT * FROM users;
SELECT * FROM bidding_items;
