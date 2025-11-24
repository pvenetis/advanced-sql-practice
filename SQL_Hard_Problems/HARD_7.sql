/*
Problem 7
Top‑5 Customers

The company distributes rewards to customers based on the amount spent each 
year. Only the top 5 customers are rewarded. Management requires a report 
containing customer IDs, customer names, order totals across all orders, 
and the customer’s rank for the top 5 customers. Customer rank is based on 
the sum of all order totals for the customer compared to all other customers’ 
sums. The customer with the largest amount spent for the year is rank 1, 
second largest is rank 2, and so on. Ties in customer yearly spending will 
receive the same rank. Use consecutive integers (e.g., 1, 1, 2, 3, 4, 4, 5). 
Only consider orders placed in year 2008 and format the customer’s name as 
“last name, first name.” Alias the derived columns with meaningful names. 
Sort the result set by customer’s sum of order totals, descending.

Table(s) Required:
oe.customers
oe.orders
*/

-- Step 1: Calculate total spending per customer for 2008
WITH order_total_ranking AS
(
    SELECT
        oe.orders.customer_id,
        -- Format customer name as "last name, first name"
        oe.customers.cust_last_name || ', ' || oe.customers.cust_first_name AS cust_name,
        SUM(oe.orders.order_total) AS order_total,
        -- Rank customers by total spending descending
        DENSE_RANK() OVER(ORDER BY SUM(oe.orders.order_total) DESC) AS rank_desc
    FROM
        oe.orders
    JOIN
        oe.customers
        ON oe.customers.customer_id = oe.orders.customer_id
    WHERE
        -- Only consider orders from 2008
        EXTRACT(YEAR FROM oe.orders.order_date) = '2008'
    GROUP BY
        oe.orders.customer_id,
        oe.customers.cust_last_name || ', ' || oe.customers.cust_first_name
)

-- Step 2: Select top 5 customers based on total spending
SELECT *
FROM
    order_total_ranking
WHERE
    rank_desc <= 5
-- Step 3: Sort by total spending descending
ORDER BY
    order_total DESC;
    
