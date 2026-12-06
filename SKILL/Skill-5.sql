SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;
SELECT SUM(sales_amount) AS total_sales
FROM sales;
SELECT
    p.product_name,
    SUM(s.sales_amount) AS total_sales
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_name;
SELECT
    c.customer_name,
    SUM(s.sales_amount) AS total_sales
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
GROUP BY c.customer_name;
SELECT
    p.category,
    SUM(s.sales_amount) AS total_sales
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.category;
