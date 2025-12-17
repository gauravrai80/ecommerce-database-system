-- ============================================
-- E-COMMERCE DATABASE QUERIES
-- ============================================
-- This script contains all required queries for the e-commerce system

USE ecommerce;

-- ============================================
-- QUERY 1: Retrieve all customers who have placed an order in the last 30 days
-- ============================================
-- This query finds customers with orders placed within the last 30 days from today
-- Uses DISTINCT to avoid duplicate customer records if they placed multiple recent orders
SELECT DISTINCT c.id, c.name, c.email, c.address
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY c.name;

-- ============================================
-- QUERY 2: Get the total amount of all orders placed by each customer
-- ============================================
-- This query calculates the sum of all orders for each customer
-- Includes customers even if they haven't placed any orders (using LEFT JOIN)
SELECT 
    c.id,
    c.name,
    c.email,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name, c.email
ORDER BY total_spent DESC;

-- ============================================
-- QUERY 3: Update the price of Product C to 45.00
-- ============================================
-- This query updates the price of the product named 'Product C'
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Verify the update
SELECT id, name, price FROM products WHERE name = 'Product C';

-- ============================================
-- QUERY 4: Add a new column discount to the products table
-- ============================================
-- This query adds a discount column to store percentage discounts (0-100)
-- Default value is 0 (no discount)
ALTER TABLE products
ADD COLUMN discount DECIMAL(5, 2) DEFAULT 0.00
COMMENT 'Discount percentage (0-100)';

-- Verify the new column
DESCRIBE products;

-- ============================================
-- QUERY 5: Retrieve the top 3 products with the highest price
-- ============================================
-- This query returns the three most expensive products
-- Ordered by price in descending order
SELECT id, name, price, description
FROM products
ORDER BY price DESC
LIMIT 3;

-- ============================================
-- QUERY 6: Get the names of customers who have ordered Product A
-- ============================================
-- This query requires a many-to-many relationship through order_items
-- Note: Since we haven't normalized yet, we'll create this after normalization
-- For now, this is a placeholder that will work after creating order_items table
-- (See Query 9 for normalization)

-- Placeholder comment: This query will be functional after normalization (Query 9)
-- The query below will work after the order_items table is created:
/*
SELECT DISTINCT c.id, c.name, c.email
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A'
ORDER BY c.name;
*/

-- ============================================
-- QUERY 7: Join the orders and customers tables
-- ============================================
-- This query retrieves customer name and order date for each order
-- Shows which customer placed which order and when
SELECT 
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- ============================================
-- QUERY 8: Retrieve the orders with a total amount greater than 150.00
-- ============================================
-- This query filters orders to show only high-value orders (> $150)
SELECT 
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
WHERE o.total_amount > 150.00
ORDER BY o.total_amount DESC;

-- ============================================
-- QUERY 9: Normalize the database by creating order_items table
-- ============================================
-- This creates a proper many-to-many relationship between orders and products
-- The order_items table stores individual products within each order

-- Create the order_items table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price_at_purchase DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- Insert sample order items based on existing orders
-- Order 1 (John Doe - $79.98): Product A + Product B
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(1, 1, 1, 29.99),  -- Product A
(1, 2, 1, 49.99);  -- Product B

-- Order 2 (Jane Smith - $169.97): Product B + Product C + Product E
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(2, 2, 1, 49.99),  -- Product B
(2, 3, 1, 39.99),  -- Product C
(2, 5, 1, 89.99);  -- Product E

-- Order 3 (Bob Johnson - $49.99): Product B
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(3, 2, 1, 49.99);  -- Product B

-- Order 4 (John Doe - $89.99): Product E
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(4, 5, 1, 89.99);  -- Product E

-- Order 5 (Alice Williams - $59.98): Product A x2
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(5, 1, 2, 29.99);  -- Product A x2

-- Order 6 (Jane Smith - $29.99): Product A
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(6, 1, 1, 29.99);  -- Product A

-- Order 7 (Charlie Brown - $139.98): Product C + Product D + Product E
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(7, 3, 1, 45.00),  -- Product C (updated price)
(7, 4, 1, 19.99),  -- Product D
(7, 5, 1, 89.99);  -- Product E

-- Order 8 (Bob Johnson - $199.96): Product B x4
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(8, 2, 4, 49.99);  -- Product B x4

-- Verify the normalization
SELECT 'Order items table created and populated successfully!' AS Status;

-- Now Query 6 can be executed (Get customers who ordered Product A)
SELECT DISTINCT c.id, c.name, c.email
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A'
ORDER BY c.name;

-- ============================================
-- QUERY 10: Retrieve the average total of all orders
-- ============================================
-- This query calculates the average order value across all orders
SELECT 
    ROUND(AVG(total_amount), 2) AS average_order_total,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_amount), 2) AS total_revenue
FROM orders;

-- ============================================
-- BONUS: Additional useful queries after normalization
-- ============================================

-- View complete order details with items
SELECT 
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    p.name AS product_name,
    oi.quantity,
    oi.price_at_purchase,
    (oi.quantity * oi.price_at_purchase) AS item_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id
ORDER BY o.id, p.name;

-- Most popular products by quantity sold
SELECT 
    p.id,
    p.name,
    SUM(oi.quantity) AS total_quantity_sold,
    COUNT(DISTINCT oi.order_id) AS number_of_orders
FROM products p
INNER JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY total_quantity_sold DESC;
