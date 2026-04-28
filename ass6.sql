                -- assignment no 6

--  1. Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- 2. Sellers Table
CREATE TABLE Sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100),
    city VARCHAR(50)
);

-- 3. Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- 4. Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 5. Order_Items Table
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);               

-- 1. Customers with their orders (including no orders)
SELECT c.*, o.*
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;


-- 2. Orders with product names and quantities
SELECT o.order_id, p.product_name, oi.quantity
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;


-- 3. Total number of orders per customer
SELECT c.customer_id, c.name, COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;


-- 4. Total number of products in each category
SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;


-- 5. Orders in last 30 days with customer name
SELECT o.order_id, c.name, o.total_amount, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.order_date >= CURRENT_DATE - INTERVAL 30 DAY;

-- 6. Sellers who sell a specific product (Laptop)
SELECT DISTINCT s.seller_name
FROM Sellers s
JOIN Product_Sellers ps ON s.seller_id = ps.seller_id
JOIN Products p ON ps.product_id = p.product_id
WHERE p.product_name = 'Laptop';


-- 7. Customers who never placed an order
SELECT *
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM Orders
);


-- 8. Orders with total > average (Subquery)
SELECT *
FROM Orders
WHERE total_amount > (
    SELECT AVG(total_amount) FROM Orders
);


-- 9. Customers with at least two orders
SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 2;


-- 10. Top 3 most ordered products
SELECT p.product_name, SUM(oi.quantity) AS total_quantity
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC
LIMIT 3;


-- 11. Products sold by multiple sellers
SELECT p.product_name
FROM Product_Sellers ps
JOIN Products p ON ps.product_id = p.product_id
GROUP BY p.product_name
HAVING COUNT(DISTINCT ps.seller_id) > 1;


-- 12. Sellers who never sold any product
SELECT *
FROM Sellers
WHERE seller_id NOT IN (
    SELECT seller_id FROM Product_Sellers
);


-- 13. Products never ordered
SELECT *
FROM Products
WHERE product_id NOT IN (
    SELECT product_id FROM Order_Items
);


-- 14. Customers with highest number of orders
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.order_id) = (
    SELECT MAX(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM Orders
        GROUP BY customer_id
    ) t
);


-- 15. Customers who ordered more than 5 different products
SELECT o.customer_id
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.customer_id
HAVING COUNT(DISTINCT oi.product_id) > 5;


-- 16. Products sold by ≥2 sellers but never ordered
SELECT p.product_name
FROM Products p
JOIN Product_Sellers ps ON p.product_id = ps.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(DISTINCT ps.seller_id) > 1
AND p.product_id NOT IN (
    SELECT product_id FROM Order_Items
);


-- 17. Customer who spent the most money
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;



-- 18. Customers who placed orders OR live in seller cities
SELECT customer_id, name FROM Customers
WHERE customer_id IN (SELECT customer_id FROM Orders)
UNION
SELECT customer_id, name FROM Customers
WHERE city IN (SELECT city FROM Sellers);


-- 19. Products in stock OR ordered
SELECT product_id FROM Product_Sellers
UNION
SELECT product_id FROM Order_Items;


-- 20. Products both ordered AND in stock
SELECT product_id FROM Product_Sellers
INTERSECT
SELECT product_id FROM Order_Items;


-- 21. Customers who ordered AND live in seller city
SELECT customer_id FROM Customers
WHERE customer_id IN (SELECT customer_id FROM Orders)
INTERSECT
SELECT customer_id FROM Customers
WHERE city IN (SELECT city FROM Sellers);


-- 22. Customers who ordered in every year
SELECT customer_id
FROM Orders
GROUP BY customer_id
HAVING COUNT(DISTINCT YEAR(order_date)) = (
    SELECT COUNT(DISTINCT YEAR(order_date)) FROM Orders
);