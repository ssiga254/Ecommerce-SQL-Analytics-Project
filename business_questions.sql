 1. Total Revenue by Product

SELECT p.product_name,
       SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name;

 2. Top 3 Products by Revenue

SELECT p.product_name,
       SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 3;



 3. Total Spending by Customer

SELECT c.customer_name,
       SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_name;

--------------------------------------------------

 4. Highest Spending Customer

SELECT c.customer_name,
       SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 1;



 5. Product Revenue Ranking

SELECT p.product_name,
       SUM(o.quantity * p.price) AS revenue,
       RANK() OVER(
           ORDER BY SUM(o.quantity * p.price) DESC
       ) AS revenue_rank
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name;



 6. Running Revenue by Order Date

SELECT o.order_date,
       SUM(o.quantity * p.price) AS revenue,
       SUM(SUM(o.quantity * p.price))
       OVER(
           ORDER BY o.order_date
       ) AS running_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY o.order_date;


 7. Previous Order Revenue

SELECT o.order_id,
       o.order_date,
       (o.quantity * p.price) AS revenue,
       LAG(o.quantity * p.price)
       OVER(
           ORDER BY o.order_date
       ) AS previous_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id;


 8. Revenue by Category

SELECT p.category,
       SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category;



 9. Average Revenue per Customer

SELECT AVG(total_spent) AS avg_customer_spending
FROM (
    SELECT c.customer_id,
           SUM(o.quantity * p.price) AS total_spent
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    JOIN products p
    ON o.product_id = p.product_id
    GROUP BY c.customer_id
);



 10. Customer Contribution Percentage

SELECT c.customer_name,
       SUM(o.quantity * p.price) AS total_spent,
       ROUND(
           SUM(o.quantity * p.price) * 100.0 /
           SUM(SUM(o.quantity * p.price)) OVER(),
           2
       ) AS contribution_percent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_name;
