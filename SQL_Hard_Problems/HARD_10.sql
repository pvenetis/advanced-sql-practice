/*
Problem 10
Consecutive Top Product Category Performances

It is the beginning of year 2024 and management over the North American sales 
region is developing a new program to reward product category managers. The 
reward program is designed to compensate a product category manager when their 
category performs better than all others for consecutive months. Performance 
is measured by total sales. To better understand how categories perform across 
consecutive months, generate a report showing the product category, month, 
year, and total sales per month. Include only the months where a product category 
was the top performer for that month. Sort the result set by product category, 
year, and month, ascending.

Table(s) Required:
oe.orders
oe.order_items
oe.product_information
oe.categories_tab
*/

-- Step 1: Calculate total sales per product category for each month
WITH monthly_category_sales AS 
(
    SELECT
        EXTRACT(MONTH FROM na.report_date) AS reporting_month,
        na.product_category,
        SUM(na.total_sale) AS total_sales,
        -- Rank categories within each month by total sales
        DENSE_RANK() OVER(PARTITION BY EXTRACT(MONTH FROM na.report_date) 
                          ORDER BY SUM(na.total_sale) DESC) AS rank_monthly_category_sales
    FROM
        north_america_sale na
    GROUP BY
        EXTRACT(MONTH FROM na.report_date),
        na.product_category
),

-- Step 2: Identify each month's top-performing category
top_monthly_category AS
(
    SELECT
        monthly_category_sales.reporting_month,
        monthly_category_sales.product_category,
        monthly_category_sales.total_sales,
        -- Rank months per category
        DENSE_RANK() OVER(PARTITION BY monthly_category_sales.product_category 
                           ORDER BY monthly_category_sales.reporting_month) AS rank_category,
        -- Get previous month for consecutive check
        LAG(monthly_category_sales.reporting_month) OVER(PARTITION BY monthly_category_sales.product_category 
                                                          ORDER BY monthly_category_sales.reporting_month) AS previous_month
    FROM
        monthly_category_sales
    WHERE
        -- Only top category per month
        monthly_category_sales.rank_monthly_category_sales = 1
),

-- Step 3: Check for consecutive months of being top category
consecutive_check AS
(
    SELECT
        top_monthly_category.reporting_month,
        top_monthly_category.product_category,
        top_monthly_category.total_sales,
        -- Flag if category was top in consecutive months
        CASE 
            WHEN top_monthly_category.reporting_month = top_monthly_category.previous_month + 1 THEN 1
            ELSE 0
        END AS is_consecutive
    FROM
        top_monthly_category
)

-- Step 4: Select consecutive top categories and format month
SELECT 
    TO_CHAR(TO_DATE(consecutive_check.reporting_month || '-2023', 'MM-YYYY'), 'MON-YYYY'),
    consecutive_check.product_category,
    consecutive_check.total_sales
FROM
    consecutive_check
WHERE
    is_consecutive = 1
-- Step 5: Sort by month ascending
ORDER BY
    consecutive_check.reporting_month ASC;