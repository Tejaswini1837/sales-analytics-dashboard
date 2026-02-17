SELECT SUM(Sales) AS total_revenue
FROM orders;

SELECT COUNT(DISTINCT Order_ID) AS total_orders
FROM orders;

SELECT Region, SUM(Sales) AS revenue
FROM orders
GROUP BY Region;

SELECT DATE_TRUNC('month', Order_Date) AS month,
       SUM(Sales)
FROM orders
GROUP BY month;

SELECT Product_Name, SUM(Sales) AS revenue
FROM orders
GROUP BY Product_Name
ORDER BY revenue DESC
LIMIT 5;