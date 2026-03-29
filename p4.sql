-- Determine how many lines you received (total_rows = 518)
SELECT COUNT(*) AS total_rows
FROM order_details od 
JOIN orders o ON od.order_id = o.id 
JOIN customers c ON o.customer_id = c.id 
JOIN products p ON od.product_id = p.id 
JOIN categories cat ON p.category_id = cat.id 
JOIN employees e ON o.employee_id = e.employee_id 
JOIN shippers s ON o.shipper_id = s.id 
JOIN suppliers sup ON p.supplier_id = sup.id 

-----------------------------------------------------

-- Change several INNER statements to LEFT or RIGHT. Determine what happens to the number of rows.
-- ADDED SOME LEFT JOINS (total_rows still 518)
SELECT COUNT(*) AS total_rows
FROM order_details od
JOIN orders o ON od.order_id = o.id
LEFT JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id;

-- ADDED SOME LEFT AND RIGHT JOINS (total_rows still 518)
SELECT COUNT(*) AS total_rows
FROM order_details od
JOIN orders o ON od.order_id = o.id
LEFT JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
RIGHT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id;


-----------------------------------------------------
-- Based on the query from step 3, do the following: select only those rows where employee_id > 3 and ≤ 10. (total_rows = 317)
SELECT COUNT(*) AS total_rows
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10;

----------------------------------------------------
-- Group by category name, count the number of rows in the group, the average product quantity (product quantity is in order_details.quantity)
SELECT c.name category_name, COUNT(*) AS total_rows, AVG(od.quantity ) avg_quantity
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY category_name;


----------------------------------------------------
-- Filter out rows where the average product quantity is greater than 21.
SELECT c.name category_name, COUNT(*) AS total_rows, AVG(od.quantity ) avg_quantity
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY category_name
HAVING avg_quantity > 21;

----------------------------------------------------
-- Sort the rows in descending order of number of rows.
SELECT c.name category_name, COUNT(*) AS total_rows, AVG(od.quantity ) avg_quantity
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY category_name
HAVING avg_quantity > 21
ORDER BY total_rows DESC;

----------------------------------------------------
-- Display (select) four lines with the first line omitted.
SELECT c.name category_name, COUNT(*) AS total_rows, AVG(od.quantity ) avg_quantity
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id
JOIN categories cat ON p.category_id = cat.id
JOIN employees e ON o.employee_id = e.employee_id
JOIN shippers s ON o.shipper_id = s.id
JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10
GROUP BY category_name
HAVING avg_quantity > 21
ORDER BY total_rows DESC
LIMIT 4
OFFSET 1;