# DB with PL and SQL Assignment1

Sales Analysis project.

1. Business Problem
A retail company wants to analyze its sales data to understand:

- Which products sell the most  
- How customers differ in purchasing behavior  
- Trends in sales over time  

This analysis helps the company improve marketing, inventory management, and business decisions.

---

2. Success Criteria
The following criteria were achieved using SQL window functions and joins:

1. **Rank top products** → `RANK()`  
2. **Running totals of sales** → `SUM() OVER()`  
3. **Growth or change from previous sales** → `LAG()`  
4. **Customer segmentation into groups** → `NTILE(4)`  
5. **Trends in average sales over time** → `AVG() OVER()`  

---

3. Tables & Schema
Three tables were created for this assignment:

**customers** – stores customer information (`customer_id`, `name`, `region`)  
**products** – stores product information (`product_id`, `product_name`, `price`)  
**sales** – records purchases (`sale_id`, `customer_id`, `product_id`, `sale_date`, `quantity`)  

4. Window Function Queries & Results

All window function queries were executed in MySQL Workbench. Screenshots are included in the screenshots folder.

-- 1. Rank top products by total sales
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

-- Screenshot: rank_top_products.png

-- 2. Running totals of product sales
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    SUM(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS running_total
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;

-- Screenshot: running_total_sales.png

-- 3. Previous sale quantities per product
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    LAG(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS previous_quantity
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;

-- Screenshot: lag_previous_sales.png

-- 4. Customer segmentation into 4 groups
SELECT 
    customers.name,
    SUM(sales.quantity) AS total_purchases,
    NTILE(4) OVER (ORDER BY SUM(sales.quantity) DESC) AS customer_group
FROM sales
INNER JOIN customers ON sales.customer_id = customers.id
GROUP BY customers.name
ORDER BY customer_group;

-- Screenshot: customer_ntile.png

-- 5. Average sales per product over time
SELECT 
    sale_date,
    products.product_name,
    sales.quantity,
    AVG(sales.quantity) OVER (PARTITION BY products.product_name ORDER BY sale_date) AS avg_quantity_so_far
FROM sales
INNER JOIN products ON sales.product_id = products.id
ORDER BY sale_date;

-- Screenshot: avg_quantity_trends.png

5. Screenshots

All screenshots of tables and queries are in the screenshots folder:

customers_table.png → all rows in the customers table

products_table.png → all rows in the products table

sales_table.png → all rows in the sales table

ranked_products.png → result of RANK() query

running_total_sales.png → result of SUM() OVER() query

lag_previous_sales.png → result of LAG() query

customer_ntile.png → result of NTILE(4) query

avg_quantity_trends.png → result of AVG() OVER() query

6. Key Insights

 1.Top Products: Certain products clearly dominate total sales — marketing should focus on these.

 2.Customer Behavior: Customers fall into distinct groups by purchasing volume — segmentation allows targeted promotions.

 3.Trends: Running totals and average trends reveal growth patterns over time — helpful for inventory planning.


7. References

MySQL / MariaDB Official Documentation: https://mariadb.com/kb/en/

SQL Tutorials: https://www.w3schools.com/sql/

Database design concepts from course materials

Installing MySQL and Creating Databases | MySQL for Beginners-Alex The Analyst (Youtube)


8. Integrity Statement

“All sources were properly cited. Implementations and analysis represent original work. No AI-generated content was copied without attribution or adaptation.”
