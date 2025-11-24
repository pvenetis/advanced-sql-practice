/*
Problem 8
Supplier Replacement

The company’s only supplier of operating systems is going out of business, 
leaving the company only a few weeks to find a new supplier before stock 
levels hit zero. The company wishes to replace the former supplier with a 
supplier they already do business with for closely related products. Here, 
closely related is defined as supplying products in any software category. 
Management wishes to receive a report containing all suppliers currently 
supplying software products to the company. In addition to the list of 
suppliers, include the number of software products each supplier currently 
supplies. Do not include the supplier going out of business (supplier ID 
103092). Sort the supplier list by the number of software products supplied, 
descending. Hint: category names starting with the word “software” satisfy 
the requirement of the supplier being closely related.

Table(s) Required:
oe.product_information
oe.categories_tab
*/

-- Step 1: Count number of software products per supplier
SELECT
    oe.product_information.supplier_id,
    COUNT(oe.product_information.product_id) AS product_count
FROM
    oe.product_information
JOIN
    oe.categories_tab 
    ON oe.product_information.category_id = oe.categories_tab.category_id
WHERE
    -- Only include products in software categories
    oe.categories_tab.category_name LIKE '%software%'
    -- Exclude the supplier going out of business
    AND oe.product_information.supplier_id != 103092
GROUP BY
    oe.product_information.supplier_id
-- Step 2: Sort suppliers by number of software products descending, then by supplier ID
ORDER BY
    product_count DESC,
    oe.product_information.supplier_id DESC;