
-- Online Retail Store Database Management System

-- Drop existing tables if they exist (for reusability)
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Create Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    join_date DATE
);

-- Create Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2),
    stock_quantity INT
);

-- Create Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Create Order_Items Table
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Create Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    amount DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Insert sample data into Customers
INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'alice@example.com', '9876543210', '123 Main St, Delhi', '2024-01-15'),
(2, 'Bob Smith', 'bob@example.com', '9876501234', '456 Park Ave, Mumbai', '2024-02-20'),
(3, 'Charlie Brown', 'charlie@example.com', '9123456789', '789 Lake Rd, Bangalore', '2024-03-05');

-- Insert sample data into Products
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000.00, 15),
(102, 'Smartphone', 'Electronics', 25000.00, 25),
(103, 'Shoes', 'Fashion', 3000.00, 50),
(104, 'Backpack', 'Accessories', 1500.00, 40),
(105, 'Wrist Watch', 'Accessories', 5000.00, 8);

-- Insert sample data into Orders
INSERT INTO Orders VALUES
(1001, 1, '2024-04-01', 'Shipped'),
(1002, 2, '2024-04-05', 'Delivered'),
(1003, 3, '2024-04-07', 'Processing');

-- Insert sample data into Order_Items
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000.00),
(2, 1001, 104, 2, 3000.00),
(3, 1002, 102, 1, 25000.00),
(4, 1003, 103, 3, 9000.00),
(5, 1003, 105, 1, 5000.00);

-- Insert sample data into Payments
INSERT INTO Payments VALUES
(501, 1001, '2024-04-01', 'Credit Card', 58000.00),
(502, 1002, '2024-04-05', 'UPI', 25000.00),
(503, 1003, '2024-04-07', 'Cash on Delivery', 14000.00);

-- Example Query 1: Get all orders with customer details
SELECT o.order_id, c.name, o.order_date, o.status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

-- Example Query 2: Find best-selling products
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Example Query 3: Check low stock products
SELECT product_name, stock_quantity
FROM Products
WHERE stock_quantity < 10;
