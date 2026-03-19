-- =================================================
-- Queries to analyze data
-- =================================================

-- See products with their category and supplier
SELECT 
    products.name,
    categories.name AS category,
    suppliers.name AS supplier,
    products.price,
    products.stock
FROM
    products
        JOIN
    categories ON products.id_category = categories.id_category
        JOIN
    suppliers ON products.id_supplier = suppliers.id_supplier;

-- Search products by category
SELECT 
    products.name
FROM
    products
        JOIN
    categories ON products.id_category = categories.id_category
WHERE
    categories.name = 'Gaming';

-- Search products by supplier
SELECT 
    products.name
FROM
    products
        JOIN
    suppliers ON products.id_supplier = suppliers.id_supplier
WHERE
    suppliers.name = 'TechSupply';

-- Count number of products in inventory
SELECT 
    COUNT(*) AS total_products
FROM
    products;

-- Count number of products in inventory by category
SELECT 
    categories.name, COUNT(products.id_product)
FROM
    products
        JOIN
    categories ON products.id_category = categories.id_category
GROUP BY categories.name;

-- Find cheapest product
SELECT 
    MIN(price)
FROM
    products;

-- Find most expensive product
SELECT 
    MAX(price)
FROM
    products;

-- Find average price
SELECT 
    AVG(price)
FROM
    products;

-- Find product with highest stock
SELECT 
    name, stock
FROM
    products
ORDER BY stock DESC
LIMIT 1;

-- Find product with least stock
SELECT 
    name, stock
FROM
    products
ORDER BY stock ASC
LIMIT 1;

-- Find average price by category
SELECT 
    categories.name AS category,
    AVG(products.price) AS average_price
FROM
    products
        JOIN
    categories ON products.id_category = categories.id_category
GROUP BY categories.name;

-- Find supplier with most products
SELECT 
    suppliers.name AS supplier,
    COUNT(products.id_product) AS total_products
FROM
    products
        JOIN
    suppliers ON products.id_supplier = suppliers.id_supplier
GROUP BY suppliers.name
ORDER BY total_products DESC
LIMIT 1;

-- Total stock value by category
SELECT 
    categories.name AS category,
    SUM(products.price * products.stock) AS total_value
FROM
    products
        JOIN
    categories ON products.id_category = categories.id_category
GROUP BY categories.name
ORDER BY total_value DESC;

-- Find products with low stock
SELECT name, stock FROM products WHERE stock < 10;

-- Average price by supplier
SELECT 
    suppliers.name AS supplier, AVG(products.price) AS avg_price
FROM
    products
        JOIN
    suppliers ON products.id_supplier = suppliers.id_supplier
GROUP BY suppliers.name;