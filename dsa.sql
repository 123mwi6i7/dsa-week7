-- DROP tables first if they already exist (optional, for re-running)
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS offices;
DROP TABLE IF EXISTS products;

--------------------------------------------------
-- 1. PAYMENTS TABLE
--------------------------------------------------
CREATE TABLE payments (
    checkNumber VARCHAR(20) PRIMARY KEY,
    paymentDate DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL
);

INSERT INTO payments (checkNumber, paymentDate, amount) VALUES
('C1001', '2024-01-10', 250.75),
('C1002', '2024-02-15', 450.00),
('C1003', '2024-03-20', 125.50);

--------------------------------------------------
-- 2. ORDERS TABLE
--------------------------------------------------
CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE NOT NULL,
    requiredDate DATE NOT NULL,
    status VARCHAR(20) NOT NULL
);

INSERT INTO orders (orderNumber, orderDate, requiredDate, status) VALUES
(101, '2024-01-05', '2024-01-15', 'In Process'),
(102, '2024-01-20', '2024-01-30', 'Shipped'),
(103, '2024-02-10', '2024-02-20', 'In Process');

--------------------------------------------------
-- 3. EMPLOYEES TABLE
--------------------------------------------------
CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    email VARCHAR(100),
    jobTitle VARCHAR(50)
);

INSERT INTO employees (employeeNumber, firstName, lastName, email, jobTitle) VALUES
(2001, 'Alice', 'Johnson', 'alice.johnson@example.com', 'Sales Rep'),
(2002, 'Bob', 'Smith', 'bob.smith@example.com', 'Sales Rep'),
(2003, 'Charlie', 'Brown', 'charlie.brown@example.com', 'Manager');

--------------------------------------------------
-- 4. OFFICES TABLE
--------------------------------------------------
CREATE TABLE offices (
    officeCode INT PRIMARY KEY,
    city VARCHAR(50),
    phone VARCHAR(20),
    addressLine1 VARCHAR(100),
    country VARCHAR(50)
);

INSERT INTO offices (officeCode, city, phone, addressLine1, country) VALUES
(1, 'Nairobi', '123-456-789', 'Westlands Avenue 10', 'Kenya'),
(2, 'Mombasa', '987-654-321', 'Moi Avenue 20', 'Kenya');

--------------------------------------------------
-- 5. PRODUCTS TABLE
--------------------------------------------------
CREATE TABLE products (
    productCode INT PRIMARY KEY,
    productName VARCHAR(100),
    quantityInStock INT,
    buyPrice DECIMAL(10,2)
);

INSERT INTO products (productCode, productName, quantityInStock, buyPrice) VALUES
(301, 'Laptop', 50, 800.00),
(302, 'Smartphone', 120, 600.00),
(303, 'Tablet', 30, 300.00),
(304, 'Headphones', 200, 50.00),
(305, 'Keyboard', 150, 20.00),
(306, 'Monitor', 75, 150.00);
