-- Create database and table
CREATE DATABASE naijamart_db;
USE naijamart_db;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

DESCRIBE products;

-- Insert products
INSERT INTO products (name, description, category, price, quantity)
VALUES
    ('Rice 5kg', 'Bag of local rice', 'Food', 9500.00, 25),
    ('Indomie Noodles', 'Chicken flavour noodles', 'Food', 350.00, 100),
    ('Milo 400g', 'Chocolate malt beverage', 'Beverages', 4500.00, 18),
    ('Peak Milk 400g', 'Powdered milk', 'Beverages', 6500.00, 15),
    ('Electric Kettle', '1.7 litre electric kettle', 'Electronics', 15000.00, 5),
    ('Standing Fan', '16 inch standing fan', 'Electronics', 45000.00, 4),
    ('Omo Detergent 1kg', 'Laundry detergent', 'Household', 3200.00, 30),
    ('Vegetable Oil 1L', 'Cooking oil', 'Food', 3500.00, 20),
    ('Plantain Chips', 'Crunchy plantain snack', 'Snacks', 500.00, 60),
    ('Gala Sausage Roll', 'Sausage pastry snack', 'Snacks', 400.00, 40),
    ('Plastic Bucket', '20 litre plastic bucket', 'Household', 2800.00, 8);
    
    
    -- Retrieve and filter products
SELECT * FROM products;
SELECT name, price, quantity FROM products;
SELECT * FROM products WHERE category = 'Food';
SELECT * FROM products WHERE price > 5000;
SELECT * FROM products WHERE quantity < 10;

-- Sort and limit products
SELECT * FROM products ORDER BY name ASC;
SELECT * FROM products ORDER BY price DESC;
SELECT * FROM products ORDER BY price ASC LIMIT 5;
SELECT * FROM products ORDER BY quantity DESC LIMIT 3;

-- Update products
UPDATE products SET price = 10000.00 WHERE id = 1;
SELECT * FROM products WHERE id = 1;

UPDATE products SET quantity = 120 WHERE id = 2;
SELECT * FROM products WHERE id = 2;

UPDATE products SET category = 'Dairy' WHERE id = 4;
SELECT * FROM products WHERE id = 4;

-- Delete a product and verify
DELETE FROM products WHERE id = 11;
SELECT * FROM products;

