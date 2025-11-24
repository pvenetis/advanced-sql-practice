/*
Problem 11
Customer Retention Analysis

The company is interested in analyzing customer retention over time. 
Management has asked for a report showing each customer, the year of 
their first order, the number of orders placed each subsequent year, 
and a flag indicating whether the customer is retained (placed at least 
one order in the following year). Only include customers with at least 
two years of order history. Sort the result set by customer ID and year, 
ascending.

Table(s) Required:
oe.customers
oe.orders
*/

-- Step 1: Extract domain from customer email
-- Step 2: Count number of customers per domain
SELECT
    SUBSTR(cust_email, INSTR(cust_email, '@') + 1) AS domain,
    COUNT(cust_email) AS domain_count
FROM
    oe.customers
GROUP BY
    -- Group by extracted domain
    SUBSTR(cust_email, INSTR(cust_email, '@') + 1)
-- Step 3: Sort domains by number of customers descending
ORDER BY
    domain_count DESC
-- Step 4: Select top 2 most common domains
FETCH FIRST 2 ROWS ONLY;
