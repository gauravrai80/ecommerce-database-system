# E-Commerce Database System

A comprehensive MySQL database solution for managing a simple e-commerce system with customers, orders, and products.

## 📋 Overview

This project implements a normalized e-commerce database with the following features:
- Customer management
- Product catalog
- Order processing
- Order items tracking (normalized structure)

## 🗂️ Database Structure

### Tables

#### `customers`
| Column | Type | Description |
|--------|------|-------------|
| id | INT (PK, AUTO_INCREMENT) | Unique customer identifier |
| name | VARCHAR(100) | Customer's full name |
| email | VARCHAR(100) | Customer's email (unique) |
| address | VARCHAR(255) | Customer's address |

#### `products`
| Column | Type | Description |
|--------|------|-------------|
| id | INT (PK, AUTO_INCREMENT) | Unique product identifier |
| name | VARCHAR(100) | Product name |
| price | DECIMAL(10, 2) | Product price |
| description | TEXT | Product description |
| discount | DECIMAL(5, 2) | Discount percentage (0-100) |

#### `orders`
| Column | Type | Description |
|--------|------|-------------|
| id | INT (PK, AUTO_INCREMENT) | Unique order identifier |
| customer_id | INT (FK) | Reference to customers table |
| order_date | DATE | Date order was placed |
| total_amount | DECIMAL(10, 2) | Total order amount |

#### `order_items` (Normalized)
| Column | Type | Description |
|--------|------|-------------|
| id | INT (PK, AUTO_INCREMENT) | Unique order item identifier |
| order_id | INT (FK) | Reference to orders table |
| product_id | INT (FK) | Reference to products table |
| quantity | INT | Quantity of product ordered |
| price_at_purchase | DECIMAL(10, 2) | Price at time of purchase |

## 🚀 Getting Started

### Prerequisites
- MySQL Server 5.7 or higher
- MySQL client or MySQL Workbench

### Installation

1. **Create the database and tables:**
   ```bash
   mysql -u your_username -p < ecommerce_setup.sql
   ```

2. **Run the queries:**
   ```bash
   mysql -u your_username -p ecommerce < ecommerce_queries.sql
   ```

### Alternative: Manual Execution

1. Open MySQL client:
   ```bash
   mysql -u your_username -p
   ```

2. Execute the setup script:
   ```sql
   source /path/to/ecommerce_setup.sql
   ```

3. Execute the queries:
   ```sql
   source /path/to/ecommerce_queries.sql
   ```

## 📊 Sample Data

The database includes sample data for:
- **5 customers** with realistic information
- **5 products** with varying prices
- **8 orders** with dates spanning recent and older orders
- **Multiple order items** demonstrating the normalized structure

## 🔍 Implemented Queries

### 1. Recent Customers (Last 30 Days)
Retrieves all customers who placed orders in the last 30 days.

### 2. Customer Order Totals
Calculates total spending for each customer across all orders.

### 3. Update Product Price
Updates Product C price to $45.00.

### 4. Add Discount Column
Adds a discount column to the products table.

### 5. Top 3 Expensive Products
Retrieves the three products with the highest prices.

### 6. Customers Who Ordered Product A
Finds all customers who have ordered Product A (requires normalized structure).

### 7. Orders with Customer Names
Joins orders and customers tables to show customer names with order dates.

### 8. High-Value Orders
Retrieves orders with total amount greater than $150.00.

### 9. Database Normalization
Creates `order_items` table to properly handle many-to-many relationship between orders and products.

### 10. Average Order Total
Calculates the average total amount across all orders.

## 🎯 Key Features

### Normalization Benefits
- **Data Integrity**: Prevents inconsistencies in product pricing
- **Flexibility**: Allows multiple products per order
- **Historical Accuracy**: Stores price at time of purchase
- **Scalability**: Easy to add new products to existing orders

### Foreign Key Constraints
- `orders.customer_id` → `customers.id` (CASCADE on delete)
- `order_items.order_id` → `orders.id` (CASCADE on delete)
- `order_items.product_id` → `products.id` (RESTRICT on delete)

## 📝 Query Highlights

All queries include:
- ✅ Clear, descriptive comments
- ✅ Proper MySQL syntax
- ✅ Efficient JOIN operations
- ✅ Appropriate indexing through primary and foreign keys
- ✅ Data validation and constraints

## 🔧 Advanced Features

### Bonus Queries Included
- Complete order details with all items
- Most popular products by quantity sold
- Revenue analytics

### Best Practices Implemented
- Use of `COALESCE` for handling NULL values
- `DISTINCT` to avoid duplicate results
- Proper date functions (`CURDATE()`, `DATE_SUB()`)
- Aggregate functions (`SUM`, `AVG`, `COUNT`)
- Meaningful aliases for readability

## 📖 Usage Examples

### Check Recent Orders
```sql
SELECT DISTINCT c.name, c.email
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
```

### View Order Details
```sql
SELECT o.id, c.name, p.name AS product, oi.quantity
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE o.id = 1;
```

## 🛠️ Maintenance

### Backup Database
```bash
mysqldump -u your_username -p ecommerce > ecommerce_backup.sql
```

### Restore Database
```bash
mysql -u your_username -p ecommerce < ecommerce_backup.sql
```

## 📚 Learning Outcomes

This project demonstrates:
- Database design and normalization (3NF)
- Primary and foreign key relationships
- Complex JOIN operations
- Aggregate functions and grouping
- Date manipulation
- Data modification (INSERT, UPDATE, ALTER)
- Query optimization techniques

## 🤝 Contributing

Feel free to fork this project and submit pull requests for improvements.

## 📄 License

This project is open source and available for educational purposes.

---

**Note**: Remember to replace `your_username` with your actual MySQL username when executing commands.
