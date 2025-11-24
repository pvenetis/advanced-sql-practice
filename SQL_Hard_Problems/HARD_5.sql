/*
Problem 5
Product Category Performance

It’s year‑end review time at the company and managers will either be praised 
or reprimanded for their product categories’ performance in year 2007. 
Performance is based on the number of times a product category appeared 
across all customer orders, not quantity sold. It has been asked of you 
to generate a report containing the top 5 and bottom 5 product categories. 
Ties in order count should be assigned the same rank. The category ID, 
category description, and number of times the product category appeared 
in year 2007 orders are the required data points. Sort the result set 
by order count, descending.

Table(s) Required:
oe.orders
oe.order_items
oe.product_information
oe.categories_tab
*/

-- Step 1: Filter orders placed in 2007
WITH orders_in_2007 AS
(
    SELECT
        oe.orders.order_id,
        order_date
    FROM
        oe.orders
    WHERE
        EXTRACT(YEAR FROM oe.orders.order_date) = 2007
),

-- Step 2: Count how many times each product category appeared in orders
WITH count_per_category AS
(
    SELECT
        oe.categories_tab.category_id,
        oe.categories_tab.category_description,
        COUNT(oe.categories_tab.category_id) AS order_count
    FROM
        orders_in_2007
    JOIN
        oe.order_items
        ON orders_in_2007.order_id = oe.order_items.order_id
    JOIN
        oe.product_information
        ON oe.order_items.product_id = oe.product_information.product_id
    JOIN
        oe.categories_tab
        ON oe.product_information.category_id = oe.categories_tab.category_id  
    GROUP BY
        oe.categories_tab.category_id,
        oe.categories_tab.category_description
),

-- Step 3: Rank categories to identify top 5 and bottom 5
product_category_performance AS
(
    SELECT 
        count_per_category.category_id,
        count_per_category.category_description,
        count_per_category.order_count,
        -- Rank descending for top performers
        DENSE_RANK() OVER(ORDER BY count_per_category.order_count DESC) AS rank_desc,
        -- Rank ascending for bottom performers
        DENSE_RANK() OVER(ORDER BY count_per_category.order_count ASC) AS rank_asc
    FROM 
        count_per_category
    ORDER BY
        order_count DESC
)

-- Step 4: Select top 5 and bottom 5 categories
SELECT
    product_category_performance.category_id,
    product_category_performance.category_description,
    product_category_performance.order_count
FROM
    product_category_performance
WHERE
    rank_desc <= 5
    OR
    rank_asc <= 5;