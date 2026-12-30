/*CREATE TABLE orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT,
    customer_zip_code_prefix TEXT,
    customer_city TEXT,
    customer_state TEXT
);

ALTER DATABASE olist_db SET datestyle = 'ISO, DMY';*/

select * from orders limit 20;
select * from customers limit 20;

SELECT 'orders' AS table_name, COUNT(*) AS total_rows FROM orders
UNION ALL
SELECT 'customers', COUNT(*) FROM customers;


select 
	case
		when order_status <> 'delivered' 
		OR order_delivered_customer_date is Null then 'Exclude'

		when order_delivered_customer_date::date 
			> order_estimated_delivery_date then 'Late'
		else 'On time'
	end as delivery_result,
count(*) as total_orders
from orders
group by delivery_result
order by delivery_result;

/*We want to analyse:
1. How many orders were delivered in each state?
2. How many orders were delivered late?
3. What percentage of orders were delivered late?*/
	
SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date::date
            > o.order_estimated_delivery_date::date
    ) AS late_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date::date
                > o.order_estimated_delivery_date::date
        ) / COUNT(*), 1
    ) AS late_percentage
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY late_percentage DESC;

-- create reviews table
-- AND import oilist_orders_review_dataset

/*CREATE TABLE reviews (
    review_id TEXT,
    order_id TEXT,
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);*/

select * from reviews limit(20);
select * from orders limit 20;
select * from customers limit 20;

with order_rating as (
select order_id, avg(review_score) as rating
from reviews
group by order_id
)
select 
case
	when o.order_delivered_customer_date::date 
	> order_estimated_delivery_date::date then 'Late'
	else 'On time'
end as delivery_result,
round(avg(r.rating),2) as average_rating
from orders o
LEFT JOIN order_rating r 
on o.order_id = r.order_id
where 
order_status = 'delivered' and
o.order_delivered_customer_date is not Null
group by delivery_result;



SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date::date
            > o.order_estimated_delivery_date::date
    ) AS late_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date::date
                > o.order_estimated_delivery_date::date
        ) / COUNT(*), 1
    ) AS late_percentage
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY late_orders DESC;


		
		
	