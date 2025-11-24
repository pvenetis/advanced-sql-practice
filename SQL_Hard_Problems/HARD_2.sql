/*
Problem 2
Mentor‑mentee Assignments

The organization has decided to start a mentorship program next month. 
This program is spearheaded by John Wayne. In order to kick‑off the 
mentorship program, John needs a list of mentors and mentees. He’s 
decided that for the first iteration of the mentorship program, mentors 
will be the most senior employee, by hire date, for each job and mentees 
will be the most recently hired employee for each job. Mentees will be 
assigned a mentor with the same job and mentor‑mentee assignments will 
be made only for those jobs with at least two employees. Only one 
mentor‑mentee assignment per job is necessary for this iteration of 
the mentorship program. John has requested that you generate a report 
containing the mentors and mentees based on his criteria. Include the 
mentor’s employee ID, mentor’s job ID, mentor’s hire date, mentee’s 
employee ID, mentee’s job ID, and mentee’s hire date in the report for 
additional context. Ensure the report is sorted by job ID, ascending. 
In the instances of multiple mentors, mentees, or both, having been 
hired on the same date and for the same job, the solution does not need 
to produce deterministic results.

Table(s) Required:
hr.employees
*/

-- List of mentors and mentees
-- Assignments are within the same job

-- Mentors = most senior employee per job (hire date)
-- Mentees = most recently hired per job

WITH hire_rank_sequence AS 
(
    SELECT
        employee_id,
        job_id,
        hire_date,
        -- Rank employees by seniority within each job
        ROW_NUMBER() OVER(PARTITION BY job_id ORDER BY hire_date ASC) AS hire_rank_senior,
        -- Rank employees by newest hire within each job
        RANK() OVER(PARTITION BY job_id ORDER BY hire_date DESC) AS hire_rank_new
    FROM
        hr.employees
),
senior_employees AS
(
    -- Only the most senior employee per job
    SELECT
        employee_id,
        job_id,
        hire_date
    FROM
        hire_rank_sequence
    WHERE
        hire_rank_senior = 1
),
newest_employees AS
(
    -- Only the most recently hired employee per job
    SELECT
        employee_id,
        job_id,
        hire_date
    FROM
        hire_rank_sequence
    WHERE
        hire_rank_new = 1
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
-- Joining mentors and mentees for qualifying jobs
SELECT
    senior_employees.employee_id as mentor_id,
    senior_employees.job_id as mentor_job,
    senior_employees.hire_date as mentor_hire_date,
    newest_employees.employee_id as mentee_id,
    newest_employees.job_id as mentee_job,
    newest_employees.hire_date as mentee_hire_date
FROM
    senior_employees
JOIN
    newest_employees
    ON senior_employees.job_id = newest_employees.job_id
JOIN
    qualifying_jobs
    ON senior_employees.job_id = qualifying_jobs.job_id
-- Sort by job for readability
ORDER BY
    senior_employees.job_id;