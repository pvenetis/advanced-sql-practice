/*
Problem 6
Online Ordering System Adoption

In late 2005, the company heavily invested in developing an online ordering 
system. The goal was by the end of 2008 for online orders to account for at 
least 50% of all orders within the year. Management is asking you to generate 
a report including: the number of online orders placed, the total number of 
orders placed across all order modes, and the number of online orders 
represented as a percentage of all orders for each year. Use the function 
ROUND to round the percentage values to two decimal places. Sort the result 
set by order year, ascending.

Table(s) Required:
oe.orders
*/

-- Step 1: Count orders per mode for each year
-- Focus on 2006–2008
WITH yearly_mode_count AS 
(
    SELECT
        EXTRACT(YEAR FROM oe.orders.order_date) AS order_year,
        oe.orders.order_mode,
        COUNT(oe.orders.order_id) AS mode_count
    FROM
        oe.orders
    WHERE 
        EXTRACT(YEAR FROM oe.orders.order_date) IN ('2006', '2007', '2008')
    GROUP BY
        EXTRACT(YEAR FROM oe.orders.order_date),
        oe.orders.order_mode
),

-- Step 2: Count total orders per year
orders_per_year AS 
(
    SELECT
        yearly_mode_count.order_year,
        SUM(mode_count) AS order_count
    FROM
        yearly_mode_count 
    GROUP BY
        yearly_mode_count.order_year
)

-- Step 3: Calculate percentage of online orders per year
SELECT
    yearly_mode_count.order_mode,
    yearly_mode_count.order_year,
    yearly_mode_count.mode_count,
    orders_per_year.order_count,
    ROUND(yearly_mode_count.mode_count /
          orders_per_year.order_count * 100, 2) AS percent_online_orders
FROM
    yearly_mode_count
JOIN orders_per_year
    ON yearly_mode_count.order_year = orders_per_year.order_year
WHERE
    -- Only consider online orders
    yearly_mode_count.order_mode = 'online'
-- Step 4: Sort results by year
ORDER BY
    yearly_mode_count.order_year;
