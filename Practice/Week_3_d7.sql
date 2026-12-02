-- Q1 
SELECT 
  c.customer_id ,
  c.name ,
  count(o.status) as total_delivered

FROM Customers c 

LEFT JOIN Orders o 
  ON c.customer_id = o.customer_id 
  AND o.status = 'Delivered'

  
GROUP BY c.customer_id , c.name ;
/* output
+-------------+--------+-----------------+
| customer_id | name   | total_delivered |
+-------------+--------+-----------------+
|           1 | Aarav  |               2 |
|           2 | Diya   |               2 |
|           3 | Kabir  |               0 |
|           4 | Meera  |               1 |
|           5 | Rohan  |               2 |
|           6 | Sana   |               1 |
|           7 | Vihaan |               0 |
|           8 | Zoya   |               0 |
+-------------+--------+-----------------+*/


-- Q2
SELECT 
  c.customer_id ,
  c.name ,
  c.city ,
  sum(o.amount) as total_ordered_amt

FROM Customers c 

LEFT JOIN Orders o 
  ON c.customer_id = o.customer_id 
  AND o.status = 'Shipped'

GROUP BY c.customer_id , c.name , c.city;

/*-- Q2 CHECK 
SELECT amount
FROM Orders
where status = 'Shipped';

output 
+-------------+--------+-----------+-------------------+
| customer_id | name   | city      | total_ordered_amt |
+-------------+--------+-----------+-------------------+
|           1 | Aarav  | Pune      |              NULL |
|           2 | Diya   | Mumbai    |              NULL |
|           3 | Kabir  | Delhi     |              NULL |
|           4 | Meera  | Pune      |              1200 |
|           5 | Rohan  | Bangalore |               800 |
|           6 | Sana   | Mumbai    |              NULL |
|           7 | Vihaan | Delhi     |              NULL |
|           8 | Zoya   | Chennai   |              NULL |
+-------------+--------+-----------+-------------------+
*/

-- Q3
SELECT 
  c.customer_id ,
  c.name , 
  o.order_id , 
  o.status 

FROM Customers c 

LEFT JOIN Orders o 
  ON c.customer_id = o.customer_id


WHERE city IN ('Pune' ,'Mumbai') 
  AND o.status = 'Delivered';
/* output 
+-------------+-------+----------+-----------+
| customer_id | name  | order_id | status    |
+-------------+-------+----------+-----------+
|           1 | Aarav |      102 | Delivered |
|           1 | Aarav |      101 | Delivered |
|           2 | Diya  |      105 | Delivered |
|           2 | Diya  |      104 | Delivered |
|           4 | Meera |      107 | Delivered |
|           6 | Sana  |      112 | Delivered |
+-------------+-------+----------+-----------+*/

-- Q4 
SELECT 
  p.product_name , 
  p.category , 
  sum(oi.qty) as Total_Quantity

FROM Products p 

LEFT JOIN OrderItems oi
  ON p.product_id = oi.product_id 

GROUP BY
  p.product_name , 
  p.category 

HAVING sum(oi.qty) > 2; 
/* output 
+---------------+-------------+----------------+
| product_name  | category    | Total_Quantity |
+---------------+-------------+----------------+
| Laptop Stand  | Accessories |              4 |
| Headphones    | Electronics |              5 |
| Notebook Pack | Stationery  |              9 |
| Webcam        | Electronics |              4 |
| Desk Lamp     | Home        |              4 |
+---------------+-------------+----------------+*/