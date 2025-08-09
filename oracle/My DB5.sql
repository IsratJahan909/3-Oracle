-- Drop tables if they already exist (for rerun safety)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE order_items';
    EXECUTE IMMEDIATE 'DROP TABLE orders';
    EXECUTE IMMEDIATE 'DROP TABLE products';
    EXECUTE IMMEDIATE 'DROP TABLE customers';
EXCEPTION
    WHEN OTHERS THEN
        NULL; -- Ignore errors if tables don't exist
END;
/

-- Create customers table with PRIMARY KEY, UNIQUE, CHECK, and DEFAULT
CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(20),
    status VARCHAR2(20) DEFAULT 'active',
    age NUMBER CHECK (age >= 18)
);

-- Create products table with PRIMARY KEY and CHECK
CREATE TABLE products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    price NUMBER CHECK (price > 0),
    stock NUMBER DEFAULT 0 CHECK (stock >= 0)
);

-- Create orders table with FOREIGN KEY referencing customers
CREATE TABLE orders (
    order_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    order_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

-- Create order_items table with COMPOSITE PRIMARY KEY and two FOREIGN KEYS
CREATE TABLE order_items (
    order_id NUMBER,
    product_id NUMBER,
    quantity NUMBER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- Insert sample data
INSERT INTO customers (customer_id, name, email, age) VALUES (1, 'Alice', 'alice@example.com', 30);
INSERT INTO customers (customer_id, name, email, age) VALUES (2, 'Bob', 'bob@example.com', 28);

INSERT INTO products (product_id, product_name, price, stock) VALUES (101, 'Laptop', 75000, 10);
INSERT INTO products (product_id, product_name, price, stock) VALUES (102, 'Mouse', 500, 50);

INSERT INTO orders (order_id, customer_id) VALUES (1001, 1);

INSERT INTO order_items (order_id, product_id, quantity) VALUES (1001, 101, 1);
INSERT INTO order_items (order_id, product_id, quantity) VALUES (1001, 102, 2);

COMMIT;

clear;