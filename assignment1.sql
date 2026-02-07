SHOW DATABASES;
USE sales_analysis;
CREATE TABLE customers (
  id INT NOT NULL PRIMARY KEY,
  name VARCHAR(50),
  region VARCHAR(50)
);
CREATE TABLE products (
  id INT NOT NULL PRIMARY KEY,
  product_name VARCHAR(50),
  price DECIMAL(10,2)
);
CREATE TABLE sales (
  sale_id INT NOT NULL PRIMARY KEY,
  customer_id INT,
  product_id INT,
  sale_date DATE,
  quantity INT,
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (id, name, region) VALUES
(1, 'Anna', 'East'),
(2, 'John', 'West'),
(3, 'Mia', 'North'),
(4, 'Leo', 'South');
INSERT INTO products (id, product_name, price) VALUES
(1, 'Laptop', 1200.00),
(2, 'Phone', 800.00),
(3, 'Tablet', 500.00),
(4, 'Headphones', 150.00);
INSERT INTO sales (sale_id, customer_id, product_id, sale_date, quantity) VALUES
(1, 1, 2, '2026-02-01', 1),
(2, 2, 1, '2026-02-03', 2),
(3, 3, 4, '2026-02-05', 1),
(4, 4, 3, '2026-02-07', 3),
(5, 1, 1, '2026-02-08', 1);
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;
SELECT customers.name, customers.region, sales.product_id, sales.sale_date, sales.quantity
FROM customers
INNER JOIN sales ON customers.id = sales.customer_id;
SELECT 
    customers.name, 
    customers.region, 
    products.product_name, 
    sales.sale_date, 
    sales.quantity
FROM sales
INNER JOIN customers ON sales.customer_id = customers.id
INNER JOIN products ON sales.product_id = products.id;
-- The query below ranks products by total sales
SELECT 
    product_name,
    total_sold,
    RANK() OVER (ORDER BY total_sold DESC) AS ranks
FROM (
    SELECT 
        products.product_name,
        SUM(sales.quantity) AS total_sold
    FROM sales
    INNER JOIN products ON sales.product_id = products.id
    GROUP BY products.product_name
) AS product_totals;
-- The query below how many of each product have been sold up to each sale
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    SUM(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS running_total
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;
-- The query below show what the previous sale quantity was
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    LAG(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS previous_quantity
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;
-- The query below divides all customers into 4 buckets from lowest to highest spenders
SELECT 
    customers.name,
    SUM(sales.quantity) AS total_purchases,
    NTILE(4) OVER (ORDER BY SUM(sales.quantity) DESC) AS customer_group
FROM sales
INNER JOIN customers ON sales.customer_id = customers.id
GROUP BY customers.name
ORDER BY customer_group;
-- The query below shows the average quantity sold per product up to each sale
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    AVG(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS avg_quantity_so_far
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;

