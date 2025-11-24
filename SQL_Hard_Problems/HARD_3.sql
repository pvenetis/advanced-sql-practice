/*
Problem 3
Fact‑checking HR

The human resource department has recently made a claim that pay within 
each job is based strictly on the duration employed. Today, you’ve been 
tasked with investigating the claim by creating a report with the necessary 
data to conclude whether the claim can be supported or disproved. Assume 
that every employee has been in the same position since being hired. In 
your report, only include details related to those jobs held by at least 
two employees. Sort the result set by job ID (ascending) and employment 
duration (descending). The method for determining whether the claim can 
be supported is up to you.

Table(s) Required:
hr.employees
hr.jobs
*/

-- Claim: Salary strictly follows tenure
-- Flag employees where salary does not match tenure ranking
-- salary_rank > tenure_rank → violation of the claim (flag = 1)
-- salary_rank <= tenure_rank → consistent with the claim (flag = 0)

WITH ranking_system AS
(
    SELECT
        employee_id,
        job_id,
        salary,
        -- Rank employees within job by salary descending
        DENSE_RANK() OVER(PARTITION BY job_id ORDER BY salary DESC) as salary_rank,
        -- Calculate years employed
        ROUND(MONTHS_BETWEEN(SYSDATE, TO_DATE(hire_date))/12, 1) as years_employed,
        -- Rank employees within job by tenure descending
        DENSE_RANK() OVER(PARTITION BY job_id ORDER BY ROUND(MONTHS_BETWEEN(SYSDATE, TO_DATE(hire_date))/12, 1) DESC) as tenure_rank
    FROM
        hr.employees
),
flagging_system AS
(
    SELECT
        employee_id,
        job_id,
        salary,
        salary_rank,
        tenure_rank,
        -- Flag violations where more tenured employee makes less
        CASE 
            WHEN salary_rank > tenure_rank THEN 1
            ELSE 0
        END as flag
    FROM
        ranking_system
),
qualifying_jobs AS 
(
    -- Only include jobs with at least 2 employees
    SELECT
        job_id,
        COUNT(employee_id) as num_emp_per_job
    FROM
        hr.employees
    GROUP BY
        job_id
    HAVING num_emp_per_job >= 2
)
SELECT
    flagging_system.job_id,
    SUM(flag) as num_violations,
    (COUNT(*) - SUM(flag)) as num_supporting,
    -- Determine if claim is supported for each job
    CASE 
        WHEN SUM(flag) < (COUNT(*) - SUM(flag)) THEN 'Salary generally follows tenure but claim not strictly supported'
        WHEN SUM(flag) = 0 THEN 'Claim strictly supported'
        ELSE 'Claim not supported'
    END as claim_status
FROM 
    flagging_system
    JOIN qualifying_jobs
    ON flagging_system.job_id = qualifying_jobs.job_id
GROUP BY
    flagging_system.job_id
ORDER BY
    flagging_system.job_id;

-- Conclusion: The claim that salary strictly follows tenure is not supported,
-- although a general positive relationship between salary and tenure exists.