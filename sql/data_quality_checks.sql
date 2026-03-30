SELECT *
FROM orders
where payment_date IS NULL;

SELECT *
From order_fulfillment
Where delivery_date < ship_date;

SELECT * 
From order_fulfillment
Where ship_date < pack_date;

SELECT * 
From orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id 
where c.customer_id is null;

Select 
order_id,
count(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;