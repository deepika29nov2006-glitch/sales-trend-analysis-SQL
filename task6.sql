USE sales_db;
CREATE TABLE online_sales(
order_id INT PRIMARY KEY,
order_date DATE,
amount DECIMAL(10,2),
product_id INT 
);
INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES
(1,'2024-01-05',500,101),
(2,'2024-01-12',700,102),
(3,'2024-02-10',1200,101),
(4,'2024-02-15',800,103),
(5,'2024-03-02',1500,102),
(6,'2024-03-20',900,104),
(7,'2024-04-05',2000,101),
(8,'2024-04-18',1000,105),
(9,'2024-05-10',2500,106),
(10,'2024-05-25',1800,103);
SELECT * FROM online_salse;
DESCRIBE online_sales;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Total_Revenue,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;