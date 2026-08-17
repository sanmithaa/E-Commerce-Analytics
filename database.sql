#creating database for e-commerce analytics
CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

#creating table for categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

#creating table for customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(100),
    registration_date DATE NOT NULL
);

#creating table for products
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);

#creating table for orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status ENUM(
        'Pending',
        'Processing',
        'Shipped',
        'Delivered',
        'Cancelled'
    ) NOT NULL,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

#creating table for ordeitems
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

#showing all tables in the database
SHOW TABLES;

#inserting the columns in categories table
INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Mobile Accessories'),
('Laptops'),
('Home Appliances'),
('Fashion'),
('Books'),
('Sports'),
('Beauty');
select * from categories;

#inserting the columns in customers table
INSERT INTO customers
(name, email, city, registration_date)
VALUES
('Sanmithaa R', 'sanmithaa@gmail.com', 'Madurai', '2025-01-15'),
('Arun Kumar', 'arun@gmail.com', 'Chennai', '2025-02-10'),
('Priya Sharma', 'priya@gmail.com', 'Coimbatore', '2025-02-25'),
('Rahul Kumar', 'rahul@gmail.com', 'Madurai', '2025-03-05'),
('Divya Raj', 'divya@gmail.com', 'Trichy', '2025-03-20'),
('Karthik M', 'karthik@gmail.com', 'Chennai', '2025-04-10'),
('Anjali S', 'anjali@gmail.com', 'Bangalore', '2025-04-25'),
('Vignesh P', 'vignesh@gmail.com', 'Salem', '2025-05-12'),
('Meena Devi', 'meena@gmail.com', 'Madurai', '2025-05-30'),
('Suresh B', 'suresh@gmail.com', 'Coimbatore', '2025-06-15'),
('Nithya K', 'nithya@gmail.com', 'Chennai', '2025-07-01'),
('Harish R', 'harish@gmail.com', 'Bangalore', '2025-07-20'),
('Keerthana M', 'keerthana@gmail.com', 'Madurai', '2025-08-05'),
('Vijay S', 'vijay@gmail.com', 'Trichy', '2025-08-22'),
('Pavithra R', 'pavithra@gmail.com', 'Salem', '2025-09-10');

#inserting the columns in products table
INSERT INTO products
(product_name, category_id, price, stock)
VALUES
('Wireless Headphones', 1, 2499.00, 50),
('Bluetooth Speaker', 1, 1999.00, 40),
('Smart Watch', 1, 3499.00, 35),
('Wireless Mouse', 2, 799.00, 100),
('Mechanical Keyboard', 2, 2499.00, 60),
('USB-C Hub', 2, 1299.00, 75),
('Dell Inspiron 15', 3, 58999.00, 15),
('HP Pavilion 14', 3, 64999.00, 12),
('Lenovo IdeaPad 3', 3, 52999.00, 20),
('Air Fryer', 4, 4999.00, 25),
('Electric Kettle', 4, 1499.00, 50),
('Mixer Grinder', 4, 3999.00, 30),
('Men Casual Shirt', 5, 1299.00, 80),
('Women Kurti', 5, 1599.00, 70),
('Running Shoes', 7, 2999.00, 45),
('Yoga Mat', 7, 999.00, 100),
('Python Programming Book', 6, 899.00, 60),
('SQL Complete Guide', 6, 799.00, 50),
('Face Wash', 8, 499.00, 100),
('Skin Care Kit', 8, 1499.00, 50);


#inserting the columns in orders table
INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2026-01-05', 'Delivered'),
(2, '2026-01-08', 'Delivered'),
(3, '2026-01-12', 'Delivered'),
(4, '2026-01-18', 'Delivered'),
(5, '2026-02-02', 'Delivered'),
(6, '2026-02-10', 'Shipped'),
(7, '2026-02-15', 'Delivered'),
(8, '2026-02-22', 'Cancelled'),
(9, '2026-03-01', 'Delivered'),
(10, '2026-03-08', 'Delivered'),
(11, '2026-03-15', 'Processing'),
(12, '2026-03-20', 'Delivered'),
(13, '2026-04-01', 'Delivered'),
(14, '2026-04-08', 'Shipped'),
(15, '2026-04-15', 'Delivered'),
(1, '2026-04-20', 'Delivered'),
(2, '2026-05-01', 'Delivered'),
(3, '2026-05-08', 'Delivered'),
(4, '2026-05-15', 'Cancelled'),
(5, '2026-05-22', 'Delivered'),
(6, '2026-06-01', 'Delivered'),
(7, '2026-06-08', 'Delivered'),
(8, '2026-06-15', 'Delivered'),
(9, '2026-06-22', 'Shipped'),
(10, '2026-07-01', 'Delivered'),
(11, '2026-07-08', 'Delivered'),
(12, '2026-07-15', 'Processing'),
(13, '2026-07-22', 'Delivered'),
(14, '2026-08-01', 'Delivered'),
(15, '2026-08-05', 'Delivered');


#inserting the columns in orders items table
INSERT INTO order_items
(order_id, product_id, quantity, price)
VALUES
(1, 1, 2, 2499.00),
(1, 4, 1, 799.00),

(2, 7, 1, 58999.00),

(3, 3, 1, 3499.00),
(3, 16, 2, 999.00),

(4, 5, 1, 2499.00),
(4, 18, 2, 799.00),

(5, 10, 1, 4999.00),
(5, 11, 2, 1499.00),

(6, 8, 1, 64999.00),

(7, 15, 1, 2999.00),
(7, 16, 1, 999.00),

(8, 2, 1, 1999.00),

(9, 17, 2, 899.00),
(9, 18, 1, 799.00),

(10, 12, 1, 3999.00),
(10, 13, 2, 1299.00),

(11, 1, 1, 2499.00),

(12, 9, 1, 52999.00),

(13, 14, 2, 1599.00),
(13, 19, 2, 499.00),

(14, 6, 2, 1299.00),

(15, 20, 1, 1499.00),
(15, 19, 2, 499.00),

(16, 1, 1, 2499.00),
(16, 3, 1, 3499.00),

(17, 7, 1, 58999.00),
(17, 4, 2, 799.00),

(18, 5, 1, 2499.00),
(18, 6, 1, 1299.00),

(19, 15, 1, 2999.00),

(20, 10, 1, 4999.00),
(20, 16, 2, 999.00),

(21, 2, 2, 1999.00),
(21, 11, 1, 1499.00),

(22, 13, 2, 1299.00),
(22, 14, 1, 1599.00),

(23, 17, 1, 899.00),
(23, 18, 2, 799.00),

(24, 3, 1, 3499.00),
(24, 4, 2, 799.00),

(25, 8, 1, 64999.00),

(26, 1, 1, 2499.00),
(26, 5, 1, 2499.00),

(27, 12, 1, 3999.00),

(28, 9, 1, 52999.00),
(28, 6, 1, 1299.00),

(29, 15, 2, 2999.00),
(29, 16, 1, 999.00),

(30, 20, 2, 1499.00),
(30, 19, 2, 499.00);


