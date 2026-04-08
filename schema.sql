-- Create the Database
CREATE DATABASE IF NOT EXISTS lutong_pinoy_db;
USE lutong_pinoy_db;

-- 1. Table for Food Categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);

-- 2. Table for Filipino Dishes
CREATE TABLE dishes (
    dish_id INT PRIMARY KEY AUTO_INCREMENT,
    dish_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 3. Table for Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(20)
);

-- 4. Table for Kitchen Staff
CREATE TABLE staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    staff_name VARCHAR(100) NOT NULL,
    role VARCHAR(50)
);

-- 5. Table for Orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    dish_id INT,
    staff_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (dish_id) REFERENCES dishes(dish_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

-- Insert Sample Records
INSERT INTO categories (category_name) VALUES ('Main Course'), ('Dessert'), ('Soup');
INSERT INTO dishes (dish_name, price, category_id) VALUES ('Adobong Manok', 150.00, 1), ('Leche Flan', 75.00, 2), ('Sinigang na Hipon', 220.00, 3);
INSERT INTO customers (full_name, contact_number) VALUES ('Juan Dela Cruz', '09123456789');
INSERT INTO staff (staff_name, role) VALUES ('Chef Boy Logro', 'Head Chef');
INSERT INTO orders (customer_id, dish_id, staff_id) VALUES (1, 3, 1);
