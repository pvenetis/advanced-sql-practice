/*
Problem 4
Single‑order Customers

The company is attempting to understand customer purchasing behavior. 
Management has noticed that some customers never place an additional 
order after the first order. In an attempt to understand why, management 
wishes to acquire a list of the customers that exhibited this behavior. 
For each customer in the list, the order data is required. Include customer 
ID, order ID, order date, order total, line‑item ID, unit price, and 
quantity data for each order. In addition to this data, include a 
line‑item total. Line‑item total is defined as the product of unit price 
and quantity for each line‑item in the customer’s order. Alias this 
column as “line_item_total.” Sort the result set by customer ID 
(ascending) and line‑item ID (ascending) for ease of use.

Table(s) Required:
oe.orders
oe.order_items
*/

-- Step 1: Aggregate order and line-item details per customer
-- Calculate line item total and count total orders per customer
WITH order_count_per_customer AS
(
    SELECT
        oe.orders.customer_id,
        oe.orders.order_id,
        oe.orders.order_date,
        oe.orders.order_total,
        oe.order_items.line_item_id,
        oe.order_items.unit_price,
        oe.order_items.quantity,
        -- Calculate total for each line item
        oe.order_items.unit_price * oe.order_items.quantity AS line_item_total,
        -- Count number of orders per customer
        COUNT(DISTINCT oe.orders.order_id)
        OVER(PARTITION BY oe.orders.customer_id) AS order_count
    FROM
        oe.orders
    JOIN
        oe.order_items
        ON oe.orders.order_id = oe.order_items.order_id   
)

-- Step 2: Select only customers with a single order
SELECT
    customer_id,
    order_id,
    order_date,
    order_total,
    line_item_id,
    unit_price,
    quantity,
    line_item_total
FROM
    order_count_per_customer
WHERE
    order_count = 1
-- Step 3: Sort results for readability
ORDER BY
    customer_id,
    line_item_id;