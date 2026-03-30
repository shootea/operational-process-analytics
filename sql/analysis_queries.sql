---Creates a complete operational view...This is often called a fact table join

SELECT
o.order_id,
c.customer_name,
c.city,
o.order_date,
o.payment_date,
f.pack_date,
f.ship_date,
f.delivery_date,
f.warehouse,
o.order_amount
FROM orders o 
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_fulfillment f 
ON o.order_id = f.order_id;


---calculates average delivery time
SELECT 
AVG(DATEDIFF(f.delivery_date,o.order_date)) AS avg_delivery_days
FROM orders o
JOIN order_fulfillment f 
ON o.order_id = f.order_id;



----- warehouse efficiency
SELECT
f.warehouse,
AVG(DATEDIFF(f.delivery_date,o.order_date)) AS avg_delivery_days
FROM orders o
JOIN order_fulfillment f 
ON o.order_id = f.order_id 
GROUP BY f.warehouse 
ORDER BY avg_delivery_days;


----- Bottlenecks in the process

SELECT
AVG(DATEDIFF(o.payment_date, o.order_date)) AS payment_processing_days,
AVG(DATEDIFF(f.pack_date, o.payment_date)) AS packing_time,
AVG(DATEDIFF(f.ship_date, f.pack_date)) AS shipping_time,
AVG(DATEDIFF(f.delivery_date, f.ship_date)) AS delivery_time
FROM orders o 
JOIN order_fulfillment f 
ON o.order_id = f.order_id;


--- Delayed query (Which order took more than 7 days)
SELECT
o.order_id,
DATEDIFF(f.delivery_date, o.order_date) AS delivery_days
FROM orders o 
JOIN order_fulfillment f 
ON o.order_id = f.order_id 
WHERE DATEDIFF (f.delivery_date , o.order_date) > 7;


