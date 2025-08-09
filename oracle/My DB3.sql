-- =========================
-- 📁 JOIN QUERIES
-- =========================

-- 🔸 1. List all products with their category names
SELECT p.product_name, c.category_name
FROM products p
JOIN product_categories c ON p.category_id = c.category_id;


-- 🔸 2. Show each order with customer name and salesman name
SELECT o.order_id, c.name AS customer_name, e.first_name || ' ' || e.last_name AS salesman_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
left JOIN employees e ON o.salesman_id = e.employee_id;

-- 🔸 3. Display all customers even if they have no orders
SELECT c.customer_id, c.name as customer_name , o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 🔸 4. List all ordre_items and the products included in each order




SELECT o.order_id, p.product_name, oi.quantity, oi.unit_price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

-- 🔸 5. Show all warehouses with their location (address, city, country)

SELECT w.warehouse_id, w.warehouse_name, l.address, l.city, c.country_name
FROM warehouses w
JOIN locations l ON w.location_id = l.location_id
JOIN countries c ON l.country_id = c.country_id;


-- 🔸 6. Display each region and its countries
SELECT r.region_name, c.country_name
FROM regions r
JOIN countries c ON r.region_id = c.region_id;


-- 🔸 7. Find product names along with the warehouses where they are stocked
SELECT p.product_name, w.warehouse_name
FROM inventories i
JOIN products p ON i.product_id = p.product_id
JOIN warehouses w ON i.warehouse_id = w.warehouse_id;

-- 🔸 8. List each employee and their manager's name
SELECT e.employee_id, e.first_name || ' ' || e.last_name AS employee_name,
       m.first_name || ' ' || m.last_name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;




-- 🔸 9. Show customers with their contact persons

SELECT c.name AS customer_name, ct.first_name || ' ' || ct.last_name AS contact_name
FROM customers c
LEFT JOIN contacts ct ON c.customer_id = ct.customer_id;



-- 🔸 10. List all employees who are not managers (i.e., no one reports to them)
SELECT e.employee_id, e.first_name || ' ' || e.last_name AS employee_name, sub.first_name
FROM employees e
LEFT JOIN employees sub ON  sub.manager_id = e.employee_id 
WHERE sub.employee_id IS NULL;



-- 🔸 11. Show the country and its region even if region data is missing
SELECT c.country_name, r.region_name
FROM countries c
LEFT JOIN regions r ON c.region_id = r.region_id;

-- 🔸 12. Display order ID, product name, and customer name
SELECT o.order_id, p.product_name, c.name AS customer_name
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id;

-- 🔸 13. List locations with their city and country name
SELECT l.location_id, l.city, c.country_name
FROM locations l
JOIN countries c ON l.country_id = c.country_id;

-- 🔸 14. Show all customers who do not have any contact person
SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN contacts ct ON c.customer_id = ct.customer_id
WHERE ct.contact_id IS NULL;

select * from contacts;
delete from contacts where contact_id in (318,319);

-- 🔸 15. List all employees who do not report to anyone (i.e., top-level managers)
SELECT employee_id, first_name || ' ' || last_name AS employee_name
FROM employees
WHERE manager_id IS NULL;

-- 🔸 16. List all products that have never been ordered
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

-- 🔸 17. Find all locations that don’t have a warehouse
SELECT l.location_id, l.address, l.city
FROM locations l
LEFT JOIN warehouses w ON l.location_id = w.location_id
WHERE w.warehouse_id IS NULL;

-- 🔸 18. Show all order items with product and customer name
SELECT oi.order_id, p.product_name, c.name AS customer_name, oi.quantity, oi.unit_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id;

-- 🔸 19. Show which employees are also salesmen (used in orders table)
SELECT DISTINCT e.employee_id, e.first_name || ' ' || e.last_name AS employee_name
FROM employees e
JOIN orders o ON e.employee_id = o.salesman_id;

-- 🔸 20. List all products with category name and also show categories with no products
SELECT p.product_name, c.category_name
FROM product_categories c
LEFT JOIN products p ON c.category_id = p.category_id;

-- =========================
-- 📊 AGGREGATE QUERIES
-- =========================

-- 🔸 1. Count the number of products in each category
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM product_categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name;


-- 🔸 2. Find the average list price and standard cost per category
SELECT c.category_name,
       AVG(p.list_price) AS avg_list_price,
       AVG(p.standard_cost) AS avg_standard_cost
FROM product_categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name;

-- 🔸 3. Show total number of orders placed by each customer
SELECT c.name AS customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 🔸 4. Display customers who have placed more than 5 orders
SELECT c.name AS customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.order_id) > 5;

-- 🔸 5. Find the total revenue (quantity * unit_price) generated per product
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

-- 🔸 6. Get the average quantity of items ordered per product
SELECT p.product_name, AVG(oi.quantity) AS avg_quantity
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name;

-- 🔸 7. List all employees and how many orders they handled (as salesman)
SELECT e.first_name || ' ' || e.last_name AS employee_name, COUNT(o.order_id) AS orders_handled
FROM employees e
LEFT JOIN orders o ON e.employee_id = o.salesman_id
GROUP BY e.first_name, e.last_name;

-- 🔸 8. Show the warehouse and total quantity of inventory per warehouse
SELECT w.warehouse_name, SUM(i.quantity) AS total_inventory
FROM warehouses w
JOIN inventories i ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_name;

-- 🔸 9. Get number of contacts for each customer
SELECT c.name AS customer_name, COUNT(ct.contact_id) AS contact_count
FROM customers c
LEFT JOIN contacts ct ON c.customer_id = ct.customer_id
GROUP BY c.name;

-- 🔸 10. Find the region with the highest number of countries
SELECT r.region_name, COUNT(c.country_id) AS country_count
FROM regions r
JOIN countries c ON r.region_id = c.region_id
GROUP BY r.region_name
ORDER BY country_count DESC
FETCH FIRST 1 ROWS ONLY;

-- 🔸 11. Display the maximum and minimum unit price per product category
SELECT c.category_name,
       MAX(p.list_price) AS max_price,
       MIN(p.list_price) AS min_price
FROM product_categories c
JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name;

-- 🔸 12. Show total number of employees under each manager
SELECT m.first_name || ' ' || m.last_name AS manager_name, COUNT(e.employee_id) AS employee_count
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
GROUP BY m.first_name, m.last_name;

-- 🔸 13. Find which customers have the highest total purchase amount
SELECT c.name AS customer_name, SUM(oi.quantity * oi.unit_price) AS total_purchase
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.name
ORDER BY total_purchase DESC;

-- 🔸 14. Get average credit limit of customers by country
-- Assuming customers are linked to locations and locations to countries
SELECT co.country_name, AVG(c.credit_limit) AS avg_credit_limit
FROM customers c
JOIN locations l ON c.address = l.address
JOIN countries co ON l.country_id = co.country_id
GROUP BY co.country_name;

-- 🔸 15. Find the top 5 products by total quantity sold
SELECT p.product_name, SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
FETCH FIRST 5 ROWS ONLY;
