/*
Problem 9
Sales Representative Performance

All sales representatives for the company report to Mary. She has recently 
mentioned that she would like to see a report containing the number of orders 
placed by customers assisted by a sales representative in years 2007 and 2008. 
This task has been assigned to you. Ensure that the report is sorted by order 
year (ascending), order count (ascending), and sales representative ID (ascending).

Table(s) Required:
oe.orders
*/

-- Step 1: Count number of orders handled by each sales representative per year
SELECT
    oe.orders.sales_rep_id,
    EXTRACT(YEAR FROM oe.orders.order_date) AS order_year,
    COUNT(oe.orders.order_id) AS order_count
FROM
    oe.orders
WHERE
    -- Only consider orders from 2007 and 2008
    EXTRACT(YEAR FROM oe.orders.order_date) IN ('2007', '2008')
    -- Only include orders with a sales representative assigned
    AND oe.orders.sales_rep_id IS NOT NULL
GROUP BY
    oe.orders.sales_rep_id,
    EXTRACT(YEAR FROM oe.orders.order_date)
-- Step 2: Sort by year, order count, and sales rep for readability
ORDER BY
    order_year,
    order_count,
    oe.orders.sales_rep_id;

