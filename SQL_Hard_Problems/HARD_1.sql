/*
Problem 1
Associate Turn-over

The human resource department is concerned that recent associate turn-over 
is largely attributed to dissatisfaction with salary. The first step HR 
wishes to take is to raise all employee salaries that are less than the 
midpoint of the salary range corresponding to the employee’s job. They’ve 
asked you to generate a report that contains only those employees meeting 
this condition. The necessary context required for the report is the 
employee ID, employee first name, employee last name, hire date, job title, 
current salary, minimum salary for the job, maximum salary for the job, and 
the new salary. The new salary should be the salary required to bring the 
employee’s salary to the midpoint value for the job. In addition, HR has 
asked, if possible, include the percent increase based on the old salary 
and new salary for each employee meeting the conditions of the report. 
Sort the report by percent increase, descending.

Table(s) Required:
hr.employees
hr.jobs
*/

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.hire_date,
    j.job_title,
    e.salary,
    j.min_salary,
    j.max_salary,
    -- Calculate new salary as midpoint of min and max
    (j.min_salary + j.max_salary) / 2 AS new_salary,
    -- Calculate percent increase to reach midpoint
    (((j.min_salary + j.max_salary) / 2) - e.salary) * 100 / e.salary AS percent_increase
FROM
    hr.employees e
    JOIN hr.jobs j
        ON e.job_id = j.job_id
WHERE
    -- Only include employees below the midpoint
    e.salary < (j.min_salary + j.max_salary) / 2
ORDER BY
    -- Sort by percent increase descending
    percent_increase DESC;