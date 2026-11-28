CREATE TABLE Customers (customer_id INT, name VARCHAR(50), city VARCHAR(50), signup_year INT);
INSERT INTO Customers VALUES
(1, 'Aarav', 'Pune', 2022), (2, 'Diya', 'Mumbai', 2022),
(3, 'Kabir', 'Delhi', 2023), (4, 'Meera', 'Pune', 2023),
(5, 'Rohan', 'Bangalore', 2021), (6, 'Sana', 'Mumbai', 2024),
(7, 'Vihaan', 'Delhi', 2024), (8, 'Zoya', 'Chennai', 2021);

CREATE TABLE Orders (order_id INT, customer_id INT, order_date DATE, status VARCHAR(20), amount INT);
INSERT INTO Orders VALUES
(101, 1, '2024-01-05', 'Delivered', 2500), (102, 1, '2024-02-11', 'Delivered', 1800),
(103, 1, '2024-03-02', 'Cancelled', 900),  (104, 2, '2024-01-20', 'Delivered', 4200),
(105, 2, '2024-02-25', 'Delivered', 3100), (106, 3, '2024-01-15', 'Cancelled', 1500),
(107, 4, '2024-03-10', 'Delivered', 2700), (108, 4, '2024-03-18', 'Shipped', 1200),
(109, 5, '2024-02-02', 'Delivered', 5600), (110, 5, '2024-02-28', 'Delivered', 2300),
(111, 5, '2024-03-25', 'Shipped', 800),    (112, 6, '2024-03-30', 'Delivered', 1900),
(113, 99, '2024-02-14', 'Delivered', 3500), (114, NULL, '2024-03-05', 'Delivered', 2000);

CREATE TABLE Products (product_id INT, product_name VARCHAR(50), category VARCHAR(30), price INT);
INSERT INTO Products VALUES
(1, 'Laptop Stand', 'Accessories', 1200), (2, 'Headphones', 'Electronics', 2500),
(3, 'Notebook Pack', 'Stationery', 300),  (4, 'Webcam', 'Electronics', 1800),
(5, 'Desk Lamp', 'Home', 900),            (6, 'Phone Case', 'Accessories', 400);

CREATE TABLE OrderItems (item_id INT, order_id INT, product_id INT, qty INT);
INSERT INTO OrderItems VALUES
(1, 101, 2, 1), (2, 101, 3, 2), (3, 102, 1, 1), (4, 102, 5, 1),
(5, 103, 3, 3), (6, 104, 4, 1), (7, 104, 2, 1), (8, 105, 2, 1),
(9, 105, 5, 1), (10, 106, 1, 1), (11, 107, 4, 1), (12, 107, 3, 1),
(13, 108, 1, 1), (14, 109, 2, 2), (15, 109, 4, 1), (16, 110, 5, 2),
(17, 111, 3, 2), (18, 112, 1, 1), (19, 112, 3, 1), (20, 113, 4, 1),
(21, 114, 5, 1);

-- Q1
SELECT o.order_id , c.name , c.city , o.amount 
FROM Orders as o 
INNER JOIN Customers as c 
ON o.customer_id = c.customer_id 
;
/*
Output:
+----------+-------+-----------+--------+
| order_id | name  | city      | amount |
+----------+-------+-----------+--------+
|      101 | Aarav | Pune      |   2500 |
|      102 | Aarav | Pune      |   1800 |
|      103 | Aarav | Pune      |    900 |
|      104 | Diya  | Mumbai    |   4200 |
|      105 | Diya  | Mumbai    |   3100 |
|      106 | Kabir | Delhi     |   1500 |
|      107 | Meera | Pune      |   2700 |
|      108 | Meera | Pune      |   1200 |
|      109 | Rohan | Bangalore |   5600 |
|      110 | Rohan | Bangalore |   2300 |
|      111 | Rohan | Bangalore |    800 |
|      112 | Sana  | Mumbai    |   1900 |
+----------+-------+-----------+--------+*/

-- Q2
SELECT c.customer_id , count(o.order_id) AS total_orders
FROM Customers as c
LEFT JOIN Orders as o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id ; 
/* output 
+-------------+--------------+
| customer_id | total_orders |
+-------------+--------------+
|           1 |            3 |
|           2 |            2 |
|           3 |            1 |
|           4 |            2 |
|           5 |            3 |
|           6 |            1 |
|           7 |            0 |
|           8 |            0 |
+-------------+--------------+*/  


-- Q3 
SELECT c.name , o.order_id
FROM Customers as c
LEFT JOIN Orders as o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL ; 
/* OUTPUT 
+--------+----------+
| name   | order_id |
+--------+----------+
| Vihaan |     NULL |
| Zoya   |     NULL |
+--------+----------+*/


-- Q4 
SELECT o.order_id
FROM Orders o
LEFT JOIN Customers c 
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL ;
-- this query definately not the proper exectuoin 
/* output 
+----------+
| order_id |
+----------+
|      113 |
|      114 |
+----------+*/