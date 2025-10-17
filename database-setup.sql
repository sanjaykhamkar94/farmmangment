-- Farm Management System Database Setup
-- Run this file to create the necessary database and tables

CREATE DATABASE IF NOT EXISTS farm_management;
USE farm_management;

-- Farmers table (users)
CREATE TABLE IF NOT EXISTS farmers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crops table
CREATE TABLE IF NOT EXISTS crops (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    farmer_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(id) ON DELETE SET NULL
);

-- Sales table
CREATE TABLE IF NOT EXISTS sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    item_name VARCHAR(100),
    sale_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    farmer_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(id) ON DELETE SET NULL
);

-- Tasks table
CREATE TABLE IF NOT EXISTS tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    priority VARCHAR(20) DEFAULT 'medium',
    due_date DATE,
    farmer_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(id) ON DELETE SET NULL
);

-- Insert demo farmer account
INSERT INTO farmers (username, password, email) 
VALUES ('farmer', 'farm123', 'farmer@farm.com')
ON DUPLICATE KEY UPDATE username=username;

-- Insert some sample data
INSERT INTO crops (name, quantity, farmer_id) VALUES 
    ('Wheat', 500, 1),
    ('Corn', 300, 1),
    ('Rice', 400, 1)
ON DUPLICATE KEY UPDATE name=name;

INSERT INTO sales (item, amount, item_name, farmer_id) VALUES 
    ('Wheat', 1200.50, 'Wheat', 1),
    ('Corn', 850.00, 'Corn', 1),
    ('Rice', 960.75, 'Rice', 1)
ON DUPLICATE KEY UPDATE item=item;

INSERT INTO tasks (description, status, priority, farmer_id) VALUES 
    ('Water the crops', 'pending', 'high', 1),
    ('Check irrigation system', 'pending', 'medium', 1),
    ('Fertilize wheat field', 'pending', 'high', 1)
ON DUPLICATE KEY UPDATE description=description;

-- Display success message
SELECT 'Database setup completed successfully!' AS Status;
SELECT COUNT(*) AS Total_Farmers FROM farmers;
SELECT COUNT(*) AS Total_Crops FROM crops;
SELECT COUNT(*) AS Total_Sales FROM sales;
SELECT COUNT(*) AS Total_Tasks FROM tasks;
