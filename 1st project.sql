select * from customer limit 20
select gender, sum(purchase_amount) as revenue
from customer
group by gender;


select customer_id,purchase_amount 
from customer where discount_applied ='Yes'
and purchase_amount > (select avg(purchase_amount) from customer) 

 
 SELECT shipping_type,
       ROUND(AVG(purchase_amount), 2) AS totalamount
FROM customer where shipping_type in('Standard','Express')
GROUP BY shipping_type;


SELECT item_purchased,
       AVG(discount_applied) * 100 AS discount_percentage
FROM customer
WHERE discount_applied IS NOT NULL
GROUP BY item_purchased
ORDER BY discount_percentage DESC
LIMIT 5;