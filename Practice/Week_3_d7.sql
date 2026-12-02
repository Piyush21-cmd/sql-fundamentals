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