-- Employee Management System Database Schema
CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;

-- Users table for authentication
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'manager') DEFAULT 'admin',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Employees table
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert default admin user (username: admin, password: admin123)
INSERT INTO users (username, password, role) 
VALUES ('admin', 'admin123', 'admin');

-- Sample employee data
INSERT INTO employees (name, email, department, position, salary, status) VALUES
('John Doe', 'john.doe@company.com', 'IT', 'Software Developer', 75000.00, 'Active'),
('Jane Smith', 'jane.smith@company.com', 'HR', 'HR Manager', 65000.00, 'Active'),
('Robert Johnson', 'robert.johnson@company.com', 'Finance', 'Financial Analyst', 70000.00, 'Active'),
('Sarah Wilson', 'sarah.wilson@company.com', 'Marketing', 'Marketing Specialist', 60000.00, 'Active'),
('Michael Brown', 'michael.brown@company.com', 'Operations', 'Operations Manager', 80000.00, 'Active');