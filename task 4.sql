--1--
SELECT COUNT(*) AS total_products
FROM production.products;

--2--
SELECT 
    AVG(list_price) AS average_price,
    MIN(list_price) AS minimum_price,
    MAX(list_price) AS maximum_price
FROM production.products;

--3--
SELECT 
    c.category_name,
    COUNT(p.product_id) AS product_count
FROM production.products p
JOIN production.categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY product_count DESC;

--4--
SELECT 
    s.store_name,
    COUNT(o.order_id) AS total_orders
FROM sales.orders o
JOIN sales.stores s ON o.store_id = s.store_id
GROUP BY s.store_name
ORDER BY total_orders DESC;

--5--
SELECT 
    UPPER(first_name) AS first_name,
    LOWER(last_name) AS last_name
FROM sales.customers
ORDER BY customer_id
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;


--6--
SELECT 
    product_name,
    LEN(product_name) AS name_length
FROM production.products
ORDER BY product_id
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;

--7--
SELECT 
    customer_id,
    LEFT(phone, 3) AS area_code
FROM sales.customers
WHERE customer_id BETWEEN 1 AND 15;


--8--
SELECT 
    order_id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    GETDATE() AS current_date
FROM sales.orders
WHERE order_id BETWEEN 1 AND 10;


--9--
SELECT 
    p.product_name,
    c.category_name
FROM production.products p
JOIN production.categories c ON p.category_id = c.category_id
ORDER BY p.product_id
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;


--10--
SELECT 
    c.first_name + ' ' + c.last_name AS customer_name,
    o.order_date
FROM sales.orders o
JOIN sales.customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;


--11--
SELECT 
    p.product_name,
    ISNULL(b.brand_name, 'No Brand') AS brand_name
FROM production.products p
LEFT JOIN production.brands b ON p.brand_id = b.brand_id;


--12--
SELECT 
    product_name,
    list_price
FROM production.products
WHERE list_price > (
    SELECT AVG(list_price) FROM production.products
)
ORDER BY list_price DESC;


--13--
SELECT 
    customer_id,
    first_name + ' ' + last_name AS customer_name
FROM sales.customers
WHERE customer_id IN (
    SELECT DISTINCT customer_id FROM sales.orders
);


--14--
SELECT 
    customer_id,
    first_name + ' ' + last_name AS customer_name,
    (SELECT COUNT(*) FROM sales.orders o WHERE o.customer_id = c.customer_id) AS order_count
FROM sales.customers c;


--15--

CREATE VIEW easy_product_list AS
SELECT 
    p.product_name,
    c.category_name,
    p.list_price
FROM production.products p
JOIN production.categories c ON p.category_id = c.category_id;
GO


SELECT *
FROM easy_product_list
WHERE list_price > 100;


--16--


ALTER VIEW customer_info AS
SELECT 
    customer_id,
    first_name + ' ' + last_name AS full_name,
    email,
    city + ', ' + state AS location
FROM sales.customers;
GO

SELECT *
FROM customer_info
WHERE location LIKE '%, CA';


--17--
SELECT 
    product_name,
    list_price
FROM production.products
WHERE list_price BETWEEN 50 AND 200
ORDER BY list_price ASC;


--18--
SELECT 
    state,
    COUNT(*) AS customer_count
FROM sales.customers
GROUP BY state
ORDER BY customer_count DESC;


--19--
SELECT 
    c.category_name,
    p.product_name,
    p.list_price
FROM production.products p
JOIN production.categories c ON p.category_id = c.category_id
WHERE p.list_price = (
    SELECT MAX(p2.list_price)
    FROM production.products p2
    WHERE p2.category_id = p.category_id
);


--20--
SELECT 
    s.store_name,
    s.city,
    COUNT(o.order_id) AS order_count
FROM sales.stores s
LEFT JOIN sales.orders o ON s.store_id = o.store_id
GROUP BY s.store_name, s.city
ORDER BY order_count DESC;

