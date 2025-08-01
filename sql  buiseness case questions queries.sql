-- 1.1 Data type of all columns in the "customers" table. 
DESCRIBE customers;

-- 1.2 Get the time range during which the orders were placed.
SELECT
    MIN(order_purchase_timestamp) AS minDate,
    MAX(order_purchase_timestamp) AS maxDate
	FROM orders; 
    
-- 1.3 Count the Cities & States of customers who ordered during the given period.
SELECT 
	COUNT( DISTINCT customer_city) AS num_of_cities,
    COUNT( DISTINCT customer_state) AS num_of_state
    FROM customers;
    
-- 2.1 Is there a growing trend in the no. of orders placed over the past years?
SELECT
    YEAR(order_purchase_timestamp) AS orders_year,
    COUNT(order_id) AS total_orders
	FROM orders
	GROUP BY orders_year
	ORDER BY orders_year; 
    
-- 2.2 Can we see some kind of monthly seasonality in terms of the no. of orders being placed?
 SELECT 
	MONTH(order_purchase_timestamp) AS orders_month,
    COUNT(order_id) AS total_monthly_orders
    FROM orders
    GROUP BY orders_month
    ORDER BY orders_month;
    
   --  2.3 During what time of the day do Brazilian customers mostly place their orders? (Dawn, Morning, Afternoon or Night)
   --    0-6 hrs: Dawn  7-12 hrs: Mornings  13-18 hrs: Afternoon  19-23 hrs: Night
SELECT
    IF(HOUR(order_purchase_timestamp) BETWEEN 0 AND 6, 'Dawn',
        IF(HOUR(order_purchase_timestamp) BETWEEN 7 AND 12, 'Morning',
            IF(HOUR(order_purchase_timestamp) BETWEEN 13 AND 18, 'Afternoon', 'Night')
        )
    ) AS time_of_day,
    COUNT(order_id) AS total_daily_orders
	FROM orders
	GROUP BY time_of_day
	ORDER BY total_daily_orders DESC;
    
-- 3.1 Get the month-on-month no. of orders placed in each state.
 SELECT
    c.customer_state,
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_year_month,
    COUNT(o.order_id) AS total_orders
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state,
    order_year_month
ORDER BY
    c.customer_state,
    order_year_month
LIMIT 10;

-- 3.2 How are the customers distributed across all the states? 
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS number_of_customers
FROM customers
GROUP BY customer_state
ORDER BY number_of_customers DESC
LIMIT  10;

-- 4.1 Get the % increase in the cost of orders from year 2017 to 2018 (include months between January to Aug only).
-- You can use the "payment_value" column in the payments table to get the cost of orders. 

SELECT
    SUM(IF(YEAR(o.order_purchase_timestamp) = 2017, p.payment_value, 0)) AS total_payment_2017,
    SUM(IF(YEAR(o.order_purchase_timestamp) = 2018, p.payment_value, 0)) AS total_payment_2018,
    (
        (
            SUM(IF(YEAR(o.order_purchase_timestamp) = 2018, p.payment_value, 0)) - 
            SUM(IF(YEAR(o.order_purchase_timestamp) = 2017, p.payment_value, 0))
        ) / SUM(IF(YEAR(o.order_purchase_timestamp) = 2017, p.payment_value, 0))
    ) * 100 AS percentage_increase
FROM orders AS o
JOIN
    payments AS p ON o.order_id = p.order_id
WHERE
    YEAR(o.order_purchase_timestamp) IN (2017, 2018)
    AND MONTH(o.order_purchase_timestamp) BETWEEN 1 AND 8;
    
-- 4.2 Calculate the Total & Average value of order price for each state.
 
SELECT
    c.customer_state,
    SUM(oi.price) AS total_price,
    AVG(oi.price) AS average_price
FROM
    order_items AS oi
JOIN
    orders AS o ON oi.order_id = o.order_id
JOIN
    customers AS c ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    total_price DESC
LIMIT 10;

-- 4.3 Calculate the Total & Average value of order freight for each state
SELECT
    c.customer_state,
    SUM(oi.freight_value) AS total_freight,
    AVG(oi.freight_value) AS average_freight
FROM
    order_items AS oi
JOIN
    orders AS o ON oi.order_id = o.order_id
JOIN
    customers AS c ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    total_freight DESC
LIMIT 10; 

-- 6.1 Find the month-on-month no. of orders placed using different payment types.

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_year_month,
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS number_of_orders
FROM
    orders AS o
JOIN
    payments AS p ON o.order_id = p.order_id
GROUP BY
    order_year_month,
    p.payment_type
ORDER BY
    order_year_month,
    p.payment_type
LIMIT 10;


SELECT
    p.payment_installments,
    COUNT(DISTINCT p.order_id) AS number_of_orders
FROM
    payments AS p
JOIN
    orders AS o ON p.order_id = o.order_id
WHERE
    o.order_status NOT IN('canceled', 'unavailable')
GROUP BY
    p.payment_installments
ORDER BY
    p.payment_installments ASC
LIMIT 10;


select distinct order_status from orders;
