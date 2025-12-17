-- ============================================
-- E-COMMERCE DATABASE SETUP
-- ============================================
-- This script creates the database and tables for a simple e-commerce system

-- Create the ecommerce database
DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- ============================================
-- TABLE: customers
-- ============================================
-- Stores customer information including name, email, and address
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(255)
);

-- ============================================
-- TABLE: products
-- ============================================
-- Stores product information including name, price, and description
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

-- ============================================
-- TABLE: orders
-- ============================================
-- Stores order information with foreign key reference to customers
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- Insert sample customers
INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john.doe@email.com', '123 Main St, New York, NY 10001'),
('Jane Smith', 'jane.smith@email.com', '456 Oak Ave, Los Angeles, CA 90001'),
('Bob Johnson', 'bob.johnson@email.com', '789 Pine Rd, Chicago, IL 60601'),
('Alice Williams', 'alice.williams@email.com', '321 Elm St, Houston, TX 77001'),
('Charlie Brown', 'charlie.brown@email.com', '654 Maple Dr, Phoenix, AZ 85001');

-- Insert sample products
INSERT INTO products (name, price, description) VALUES
('Product A', 29.99, 'High-quality product with excellent features'),
('Product B', 49.99, 'Premium product for professional use'),
('Product C', 39.99, 'Best-selling product with great reviews'),
('Product D', 19.99, 'Budget-friendly option with good quality'),
('Product E', 89.99, 'Luxury product with advanced features');

-- Insert sample orders (including recent orders within last 30 days)
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-12-01', 79.98),   -- John Doe - Recent order
(2, '2024-11-25', 169.97),  -- Jane Smith - Recent order
(3, '2024-10-15', 49.99),   -- Bob Johnson - Older order
(1, '2024-12-10', 89.99),   -- John Doe - Recent order
(4, '2024-12-05', 59.98),   -- Alice Williams - Recent order
(2, '2024-11-20', 29.99),   -- Jane Smith - Older order
(5, '2024-12-15', 139.98),  -- Charlie Brown - Recent order
(3, '2024-12-12', 199.96);  -- Bob Johnson - Recent order

-- Display confirmation message
SELECT 'Database and tables created successfully!' AS Status;
