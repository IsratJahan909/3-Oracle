select * from orders;
select * from customers;
select * from products;
select * from order_items;
select * from employees;
select * from product_categories;

SELECT 
    o.order_id,
    o.order_date,
    c.name AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_price,
    e.first_name || ' ' || e.last_name AS salesman_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.salesman_id = e.employee_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN product_categories pc ON p.category_id = pc.category_id
WHERE pc.category_name = 'CPU'
  AND oi.quantity > 50;
  
select * from  order_view WHERE category_name = 'CPU' AND quantity > 50;

select * from  order_view WHERE category_name = 'CPU' AND quantity > 50;

select product_name, sum(total) total 
 from  order_view 
 group by product_name; 
 
SELECT * FROM order_view
WHERE product_name like '%cial%';


  
CREATE OR REPLACE VIEW order_view AS
   SELECT 
    o.order_id, 
    o.order_date, 
    c.name AS customer_name, 
    p.product_name,
    oi.quantity ,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total,
    e.first_name || ' ' || e.last_name AS employee_name,
    pc.category_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN employees e ON o.salesman_id = e.employee_id
JOIN product_categories pc ON p.category_id = pc.category_id;

  
  
  
SELECT p.product_id, p.product_name, sum(i.quantity) AS total_inventory_quantity
FROM products p
JOIN inventories i ON p.product_id = i.product_id
WHERE p.product_id NOT IN (
    SELECT DISTINCT product_id FROM order_items
)
group by p.product_id, p.product_name order by 1;


--1
SELECT
    p.product_id,
    p.product_name,
    SUM(i.quantity) AS total_inventory_quantity
FROM products p
    JOIN inventories i ON p.product_id = i.product_id
WHERE p.product_id NOT IN (
        SELECT DISTINCT
            product_id
        FROM
            order_items
    )
GROUP BY p.product_id, p.product_name;

--2
SELECT DISTINCT 
       e.employee_id, 
       e.first_name || ' ' || e.last_name AS employee_name
FROM employees e
JOIN orders o ON e.employee_id = o.salesman_id;


select employee_id from employees minus
select distinct(salesman_id) from orders;

















