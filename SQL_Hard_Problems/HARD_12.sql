/*
Problem 12
High-Value Orders by Region

The company wants to identify high-value orders for each region to focus 
on strategic account management. A high-value order is defined as any 
order with a total greater than $5,000. Generate a report containing 
order ID, customer ID, customer region, order date, and order total for 
all high-value orders. Sort the result set by region (ascending) and 
order total (descending).

Table(s) Required:
oe.orders
oe.customers
*/

-- Step 1: Calculate total purchases and spending per member
WITH total_purchases AS
(
    SELECT
        purchase.member_id,
        COUNT(purchase.purchase_id) AS purchase_count,
        SUM(purchase.purchase_total) AS total_spent
    FROM
        purchase
    GROUP BY
        purchase.member_id
),

-- Step 2: Summarize member details with current and next tier info
member_summary AS
(
    SELECT
        tp.member_id,
        m.member_type_id,
        mt.description AS member_type,
        mt.annual_cost,
        mt.discount,
        tp.purchase_count,
        tp.total_spent,
        -- Calculate savings at current tier
        tp.total_spent * mt.discount AS amount_saved,
        -- Information for next membership tier
        mt_next.description AS next_tier_type,
        mt_next.annual_cost AS next_tier_annual_cost,
        mt_next.discount AS next_tier_discount,
        -- Calculate potential savings at next tier
        tp.total_spent * mt_next.discount AS next_tier_amount_saved,
        -- Calculate additional savings if member upgraded
        (tp.total_spent * mt_next.discount) - (tp.total_spent * mt.discount) AS increased_savings
    FROM total_purchases tp
    JOIN member m
        ON tp.member_id = m.member_id
    JOIN member_type mt
        ON m.member_type_id = mt.member_type_id
    JOIN member_type mt_next
        ON m.member_type_id + 1 = mt_next.member_type_id
)

-- Step 3: Display summarized member data ordered by member type
SELECT *
FROM 
    member_summary
ORDER BY 
    member_type_id ASC;