/*
Question 01:
Find the top 3 customers based on total revenue.

Tables:
Customers
Orders

Solution:
*/

SELECT
    customer_id,
    SUM(revenue) AS total_revenue
FROM Orders
GROUP BY customer_id;
